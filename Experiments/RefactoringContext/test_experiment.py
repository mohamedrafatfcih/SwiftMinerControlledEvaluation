import argparse
from contextlib import redirect_stdout
import io
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import experiment as study


def event(name, old, new, file="Input.swift", origin="base"):
    return {"type": name, "origin": origin,
            "evidence": {"/old_file": old, "/current_file": new, "/file": file}}


def prediction(old, new, file="Input.swift"):
    return {"type": "Rename File", "old_file": old, "current_file": new, "file": file}


class ExperimentTests(unittest.TestCase):
    def test_enum_case_evidence_matches_its_exact_encoded_key(self):
        evidence = {"/currentContent/annotation/available": {}}
        expected = [{"type": "addAttribute", "origin": "base", "evidence": evidence}]
        predictions = [
            {"type": "Add attribute", "currentContent": {"annotation": {"available": {}}}},
            {"type": "Add attribute", "currentContent": {"annotation": {"escaping": {}}}},
        ]
        study.validate_events(expected, {"addAttribute"})
        self.assertEqual(study.score(expected, predictions, {"Add attribute": "addAttribute"})["counts"],
                         {"addAttribute": [1, 1, 0]})

    def test_one_to_one_evidence_wrong_entity_duplicate_and_miss(self):
        expected = [event("fileRename", "A.swift", "B.swift"), event("fileRename", "D.swift", "E.swift")]
        actual = [prediction("A.swift", "B.swift"), prediction("A.swift", "B.swift"),
                  prediction("D.swift", "F.swift")]
        scored = study.score(expected, actual, {"Rename File": "fileRename"})
        self.assertEqual(scored["counts"], {"fileRename": [1, 2, 1]})

    def test_overlapping_evidence_uses_maximum_matching(self):
        broad = {"type": "fileRename", "origin": "base", "evidence": {"/old_file": "A.swift"}}
        expected = [broad, event("fileRename", "A.swift", "B.swift")]
        actual = [prediction("A.swift", "B.swift"), prediction("A.swift", "C.swift")]
        scored = study.score(expected, actual, {"Rename File": "fileRename"})
        self.assertEqual(scored["counts"], {"fileRename": [2, 0, 0]})

    def test_near_miss_keeps_valid_cooccurring_event(self):
        other = {"type": "addFile", "origin": "base", "evidence": {"/path": "C.swift"}}
        result = study.score([other], [prediction("A.swift", "B.swift"), {"type": "Add File", "path": "C.swift"}],
                             {"Rename File": "fileRename", "Add File": "addFile"})
        self.assertEqual(result["counts"], {"addFile": [1, 0, 0], "fileRename": [0, 1, 0]})
        self.assertEqual(study.metric_counts((0, 1, 0))["recall"], None)

    def test_group_names_match_in_any_order(self):
        label = {"type": "changeDirectory", "origin": "base",
                 "evidence": {"/old": "Sources", "/new": "Core", "/names": ["A", "B"]}}
        detections = [{"type": "Move Directory", "old": "Sources", "new": "Core", "names": ["B", "A"]},
                      {"type": "Move Directory", "old": "Sources", "new": "Core", "names": ["A", "A"]}]
        self.assertEqual(study.score([label], detections, {"Move Directory": "changeDirectory"})["counts"],
                         {"changeDirectory": [1, 1, 0]})

    def test_context_only_preserves_before_and_mixed_preserves_base_edit(self):
        case = {"id": "x", "family": "x", "target": "structRename", "scenario": "clear_positive",
                "before": {"Input.swift": "struct A {}\n// old\n"},
                "after": {"Input.swift": "struct B {}\n// old\n"},
                "contexts": [{"kind": "ordinary", "placement": "same_file", "path": "Input.swift",
                              "old": "// old", "new": "// new"}]}
        matrix = study.design_matrix({"structRename": {}})
        isolated, mixed, control = list(study.comparisons(case, matrix))
        self.assertEqual(isolated[1], mixed[1])
        self.assertEqual(isolated[1], control[1])
        self.assertEqual(mixed[2]["Input.swift"], "struct B {}\n// new\n")
        self.assertEqual(control[2]["Input.swift"], "struct A {}\n// new\n")

    def test_command_failure_is_recorded_without_a_prediction(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            miner = directory / "miner"
            miner.write_text("#!/bin/sh\necho bad-input >&2\nexit 4\n")
            miner.chmod(0o755)
            command, predictions, failure = study.compare(miner, {}, {}, directory / "raw", directory)
            self.assertEqual(command[1], "directories")
            self.assertIsNone(predictions)
            self.assertEqual(failure, "exit status 4")
            self.assertEqual((directory / "raw.stderr").read_text(), "bad-input\n")

    def test_same_file_context_can_follow_a_file_rename(self):
        case = {"id": "x", "family": "x", "target": "fileRename", "scenario": "realistic_variant",
                "before": {"Old.swift": "// old\n"}, "after": {"New.swift": "// old\n"},
                "contexts": [{"kind": "ordinary", "placement": "same_file", "before_path": "Old.swift",
                              "path": "New.swift", "old": "// old", "new": "// new"}]}
        matrix = study.design_matrix({"fileRename": {}})
        isolated, mixed, control = list(study.comparisons(case, matrix))
        self.assertEqual(isolated[1], mixed[1])
        self.assertEqual(mixed[2], {"New.swift": "// new\n"})
        self.assertEqual(control[2], {"Old.swift": "// new\n"})

    def test_identical_documents_score_deterministically(self):
        rows = [[(1, 0, 0), (0, 1, 1)], [(0, 1, 1), (1, 0, 0)], [(1, 0, 0), (1, 0, 0)]]
        first = study.summarize(rows, 912, paired=True)
        self.assertEqual(first, study.summarize(rows, 912, paired=True))
        self.assertEqual(first["precision_delta"], 0)
        self.assertEqual(first["recall_delta"], 0)
        self.assertAlmostEqual(study.wilson(2, 2)[0], 0.34238, places=4)

    def test_case_manifest_reads_real_swift_with_unchanged_source_bytes(self):
        with tempfile.TemporaryDirectory() as temp:
            case = Path(temp) / "source-case"
            (case / "after" / "Sources").mkdir(parents=True)
            (case / "after" / "Sources" / "Fixture.swift").write_bytes(b"struct Fixture {}\r\n")
            context = case / "contexts" / "ordinary" / "different_file"
            context.mkdir(parents=True)
            (context / "old.swift").write_bytes(b"// old\r\n")
            (context / "new.swift").write_bytes(b"// new\r\n")
            manifest = {
                "id": "source-case", "family": "x", "target": "addFile", "scenario": "clear_positive",
                "files": {"before": [], "after": ["Sources/Fixture.swift"]},
                "contexts": [{"kind": "ordinary", "placement": "different_file", "path": "Context.swift"}],
            }
            study.write_json(case / "case.json", manifest)
            actual = study.load_case(case)
            self.assertEqual(actual["before"], {})
            self.assertEqual(actual["after"], {"Sources/Fixture.swift": "struct Fixture {}\r\n"})
            self.assertEqual(actual["contexts"][0]["old"], "// old\r\n")
            self.assertEqual(actual["contexts"][0]["new"], "// new\r\n")
            (case / "after" / "Extra.swift").write_text("struct Extra {}\n")
            with self.assertRaisesRegex(ValueError, "Swift files differ from the manifest"):
                study.load_case(case)

    @unittest.skipUnless((study.DEFAULT_MINER_REPO / study.CATALOG_SOURCE).is_file(),
                         "sibling SwiftMiner checkout is unavailable")
    def test_corpus_covers_the_matrix(self):
        types, prepared, audit = study.load_study(study.DEFAULT_DATASET)
        self.assertEqual(len(types), 160)
        self.assertEqual(audit["authored_cases"], len(prepared))
        self.assertTrue(audit["authored_coverage_complete"])
        self.assertEqual(audit["authored_cells"], audit["required_cells"])
        self.assertEqual(audit["required_cells"], 1120)
        async_cases = {case["scenario"] for case, _, _ in prepared.values()
                       if case["target"] == "changeAsyncSpecifier"}
        self.assertEqual(async_cases, set(study.SCENARIOS) - {"mixed_edits"})
        self.assertTrue(audit["by_type"]["changeAsyncSpecifier"]["below_sample_target"])
        sources = {source for _, conditions, _ in prepared.values() for _, before, after in conditions
                   for snapshot in (before, after) for source in snapshot.values()}
        self.assertTrue(any(") reasync {" in source for source in sources))
        self.assertEqual(audit["unreviewed_cases"], sorted(case_id for case_id, (_, _, labels) in prepared.items()
                                                         if labels is None))
        self.assertGreater(audit["reviewed_cells"], 0)

    def test_official_scoring_requires_reviewed_labels(self):
        target = "returnExpr"
        types = {target: {}}
        prepared = {"unreviewed": ({"target": target}, [], None)}
        audit = {"coverage_complete": False, "unreviewed_cases": ["unreviewed"],
                 "by_type": {target: {"missing_scenarios": [], "context_balanced": True}}}
        with self.assertRaisesRegex(ValueError, "Official scoring requires"):
            study.run_study(None, types, prepared, audit)
        with self.assertRaisesRegex(ValueError, f"Scoring {target} requires reviewed labels"):
            study.run_study(argparse.Namespace(target=target), types, prepared, audit)

    def test_fake_cli_json_can_be_scored_end_to_end(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            miner = directory / "miner"
            output = {"refactorings": [prediction("A.swift", "B.swift")]}
            miner.write_text("#!/bin/sh\ncat <<'EOF'\n" + json.dumps(output) + "\nEOF\n")
            miner.chmod(0o755)
            _, predictions, failure = study.compare(miner, {"A.swift": "struct A {}"}, {"B.swift": "struct A {}"},
                                                    directory / "raw", directory)
            self.assertIsNone(failure)
            scored = study.score([event("fileRename", "A.swift", "B.swift")], predictions,
                                 {"Rename File": "fileRename"})
            self.assertEqual(scored["counts"], {"fileRename": [1, 0, 0]})

    def test_rerun_saves_raw_data_and_the_same_score_hash(self):
        case = {"id": "x", "family": "x", "target": "fileRename", "scenario": "clear_positive"}
        inputs = ({"A.swift": "struct A {}"}, {"B.swift": "struct A {}"})
        conditions = [("isolated", *inputs), ("mixed/ordinary/different_file", *inputs)]
        labels = {name: [event("fileRename", "A.swift", "B.swift")] for name, _, _ in conditions}
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            miner = directory / "miner"
            result = {"refactorings": [prediction("A.swift", "B.swift")]}
            miner.write_text("#!/bin/sh\ncat <<'EOF'\n" + json.dumps(result) + "\nEOF\n")
            miner.chmod(0o755)
            identity = {"executable_sha256": study.sha256(miner)}
            prepared = {"x": (case, conditions, labels), "unreviewed": ({"target": "addFile"}, [], None)}
            audit = {"coverage_complete": False, "unreviewed_cases": ["unreviewed"],
                     "by_type": {"fileRename": {"missing_scenarios": [], "context_balanced": True}}}
            types = {"fileRename": {"wire": "Rename File"}, "addFile": {"wire": "Add File"}}
            reports = []
            for version in ("first", "second"):
                output = directory / version
                args = argparse.Namespace(miner=miner, miner_sha256=identity["executable_sha256"],
                                          output=output, seed=42, dataset=directory, target="fileRename",
                                          miner_repo=study.DEFAULT_MINER_REPO)
                with patch.object(study, "build_identity", return_value=identity), redirect_stdout(io.StringIO()):
                    self.assertFalse(study.run_study(args, types, prepared, audit))
                self.assertEqual(len(list((output / "raw").glob("*.stdout"))), 2)
                self.assertEqual(study.read_json(output / "frozen.json")[0]["case"], case)
                reports.append(study.read_json(output / "report.json"))
            self.assertEqual(reports[0], reports[1])
            self.assertEqual(reports[0]["target"], "fileRename")
            block = reports[0]["metrics"]["mixed/ordinary/different_file"]
            self.assertEqual(block["fileRename"]["recall_delta"], 0)


if __name__ == "__main__":
    unittest.main()
