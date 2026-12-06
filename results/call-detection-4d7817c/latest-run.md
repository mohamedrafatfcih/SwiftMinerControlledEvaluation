# SwiftMiner controlled evaluation results

We evaluated SwiftMiner build `4d7817c` on **6,042 comparisons across 962 Swift cases**. The cases cover 160 refactoring types and 1,120 required scenario cells. The scores use the saved predictions and the corrected source labels from corpus commit `d07faec`.

## What the numbers mean

- **Precision** was **80.64%**. Of 6,455 changes reported by SwiftMiner, 5,205 matched a reviewed label.
- **Recall** was **95.16%**. Of 5,470 changes in the reviewed labels, SwiftMiner found 5,205.
- **False alarms** were the 1,250 reported changes left over after matching. An extra report about the same change also counts as a false alarm.
- **Misses** were the 265 reviewed changes with no matching prediction.

The pooled 95% intervals were 75.17% to 86.03% for precision and 92.59% to 97.34% for recall. There were 0 execution failures and 0 scoring failures. 0 context-only comparisons had a false alarm or miss.

## Enhanced detectors

The call detectors now classify added and removed standalone calls in existing bodies. The member-access detectors also recognize property changes in a call argument when its base stays the same.

| Canonical type | Isolated correct | Isolated false alarms | Isolated misses | Isolated precision | Isolated recall | Pooled correct | Pooled false alarms | Pooled misses | Pooled precision | Pooled recall |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `addFunctionCall` | 22 | 10 | 2 | 68.75% | 91.67% | 90 | 30 | 10 | 75.00% | 90.00% |
| `removeFunctionCall` | 10 | 5 | 0 | 66.67% | 100.00% | 30 | 15 | 0 | 66.67% | 100.00% |
| `addMemberAccess` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeMemberAccess` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `replaceMemberAccess` | 6 | 0 | 0 | 100.00% | 100.00% | 20 | 0 | 0 | 100.00% | 100.00% |

## Sample label review

`draft_renameParameterLabel_clear_positive` changes the external label of `harborScale` from `from` to `startingAt`. The parameter is still called `start` inside the function.

```diff
-func harborScale(from start: Int) -> Int { start + 1 }
+func harborScale(startingAt start: Int) -> Int { start + 1 }
```

One review recorded a rename. The other also recorded a parameter-naming event. The reconciled label keeps one `renameParameterLabel` because the same parameter had a visible label on both sides. The evidence identifies the file, line, internal parameter name, and both external labels. SwiftMiner reported both types. The rename matched, and the extra report counted as one false alarm.

## Results by comparison condition

| Condition | Comparisons | Correct | False alarms | Misses | Precision | Recall |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Main edit alone | 962 | 840 | 410 | 85 | 67.20% | 90.81% |
| Main edit and ordinary edit in another file | 640 | 385 | 170 | 37 | 69.37% | 91.23% |
| Main edit and ordinary edit in the same file | 630 | 378 | 170 | 37 | 68.98% | 91.08% |
| Main edit and refactoring in another file | 640 | 1,176 | 250 | 53 | 82.47% | 95.69% |
| Main edit and refactoring in the same file | 630 | 1,156 | 250 | 53 | 82.22% | 95.62% |
| Ordinary edit alone in another file | 640 | 0 | 0 | 0 | Undefined | Undefined |
| Ordinary edit alone in the same file | 630 | 0 | 0 | 0 | Undefined | Undefined |
| Refactoring alone in another file | 640 | 640 | 0 | 0 | 100.00% | 100.00% |
| Refactoring alone in the same file | 630 | 630 | 0 | 0 | 100.00% | 100.00% |
| **All conditions** | **6,042** | 5,205 | 1,250 | 265 | 80.64% | 95.16% |

An undefined metric has a denominator of zero. The pooled result counts each condition as a separate comparison. Uncertainty uses case families so related comparisons stay together. The [machine-readable report](finalized-scores/report.json) includes paired changes for the same base cases.

## Results by refactoring type

With the main edit alone, **19 types** had at least one missed label and **15 types** had zero recall with positive examples. The table puts the most isolated misses first. For 160 of 160 types, at least one pooled interval was unavailable or missed the 10-point half-width target.

We corrected the encoded label evidence for 70 expected events across 16 cases after inspecting the saved outputs and verifying the Swift source and encoder. The correction covers the attribute enum key, the throw operand representation, and trailing semicolons in switch-case returns. The expected event types and counts stay the same. [Evidence corrections](finalized-scores/evidence-corrections.json).

5 unmatched pairs still share a type within the same comparison. In the affected `infixRightOperand` case, the source changes `360` to `360.0`. SwiftMiner reports `turns` as the new operand. That prediction does not match the source change.

| Canonical type | Isolated correct | Isolated false alarms | Isolated misses | Isolated precision | Isolated recall | Pooled correct | Pooled false alarms | Pooled misses | Pooled precision | Pooled recall |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `addGetterAccessor` | 0 | 5 | 5 | 0.00% | 0.00% | 0 | 15 | 15 | 0.00% | 0.00% |
| `removeGetterAccessor` | 0 | 5 | 5 | 0.00% | 0.00% | 0 | 15 | 15 | 0.00% | 0.00% |
| `addTryWrappingType` | 1 | 0 | 5 | 100.00% | 16.67% | 5 | 0 | 15 | 100.00% | 25.00% |
| `awaitExpr` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `changeDeinitializer` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `extractAndMoveFunction` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `extractFunction` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `extractInitializer` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `extractType` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `inlineFunction` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `inlineInitializer` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `moveAndInlineFunction` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `removeTryWrappingType` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `replaceTryWrappingType` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `safeUnwrapOptional` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `tryExpr` | 0 | 0 | 5 | Undefined | 0.00% | 0 | 0 | 15 | Undefined | 0.00% |
| `addFunctionCall` | 22 | 10 | 2 | 68.75% | 91.67% | 90 | 30 | 10 | 75.00% | 90.00% |
| `infixRightOperand` | 16 | 1 | 2 | 94.12% | 88.89% | 70 | 5 | 10 | 93.33% | 87.50% |
| `replaceAccessors` | 5 | 0 | 1 | 100.00% | 83.33% | 15 | 0 | 5 | 100.00% | 75.00% |
| `addStatement` | 5 | 62 | 0 | 7.46% | 100.00% | 15 | 190 | 0 | 7.32% | 100.00% |
| `removeVariable` | 5 | 50 | 0 | 9.09% | 100.00% | 15 | 150 | 0 | 9.09% | 100.00% |
| `removeStatement` | 5 | 47 | 0 | 9.62% | 100.00% | 15 | 145 | 0 | 9.38% | 100.00% |
| `addVariable` | 5 | 25 | 0 | 16.67% | 100.00% | 15 | 75 | 0 | 16.67% | 100.00% |
| `removeFunction` | 5 | 25 | 0 | 16.67% | 100.00% | 15 | 75 | 0 | 16.67% | 100.00% |
| `replaceArguments` | 31 | 22 | 0 | 58.49% | 100.00% | 753 | 70 | 0 | 91.49% | 100.00% |
| `changeDirectory` | 5 | 20 | 0 | 20.00% | 100.00% | 15 | 60 | 0 | 20.00% | 100.00% |
| `returnExpr` | 15 | 16 | 0 | 48.39% | 100.00% | 65 | 50 | 0 | 56.52% | 100.00% |
| `addExtension` | 5 | 15 | 0 | 25.00% | 100.00% | 15 | 45 | 0 | 25.00% | 100.00% |
| `addConformedType` | 5 | 10 | 0 | 33.33% | 100.00% | 15 | 30 | 0 | 33.33% | 100.00% |
| `addFunction` | 6 | 10 | 0 | 37.50% | 100.00% | 20 | 30 | 0 | 40.00% | 100.00% |
| `callName` | 5 | 10 | 0 | 33.33% | 100.00% | 15 | 30 | 0 | 33.33% | 100.00% |
| `changeReturnType` | 5 | 10 | 0 | 33.33% | 100.00% | 15 | 30 | 0 | 33.33% | 100.00% |
| `renameParameterLabel` | 5 | 10 | 0 | 33.33% | 100.00% | 15 | 30 | 0 | 33.33% | 100.00% |
| `addAccessors` | 5 | 5 | 0 | 50.00% | 100.00% | 15 | 15 | 0 | 50.00% | 100.00% |
| `addInitializer` | 5 | 5 | 0 | 50.00% | 100.00% | 15 | 15 | 0 | 50.00% | 100.00% |
| `addParameter` | 10 | 5 | 0 | 66.67% | 100.00% | 30 | 15 | 0 | 66.67% | 100.00% |
| `addProtocol` | 5 | 5 | 0 | 50.00% | 100.00% | 15 | 15 | 0 | 50.00% | 100.00% |
| `addStruct` | 6 | 5 | 0 | 54.55% | 100.00% | 20 | 15 | 0 | 57.14% | 100.00% |
| `moveEnum` | 5 | 5 | 0 | 50.00% | 100.00% | 15 | 15 | 0 | 50.00% | 100.00% |
| `moveStruct` | 5 | 5 | 0 | 50.00% | 100.00% | 15 | 15 | 0 | 50.00% | 100.00% |
| `nameFunctionParameter` | 5 | 5 | 0 | 50.00% | 100.00% | 15 | 15 | 0 | 50.00% | 100.00% |
| `removeAccessors` | 5 | 5 | 0 | 50.00% | 100.00% | 15 | 15 | 0 | 50.00% | 100.00% |
| `removeFunctionCall` | 10 | 5 | 0 | 66.67% | 100.00% | 30 | 15 | 0 | 66.67% | 100.00% |
| `removeInitializer` | 5 | 5 | 0 | 50.00% | 100.00% | 15 | 15 | 0 | 50.00% | 100.00% |
| `changeGenericClause` | 5 | 1 | 0 | 83.33% | 100.00% | 15 | 5 | 0 | 75.00% | 100.00% |
| `changeTypeAlias` | 5 | 1 | 0 | 83.33% | 100.00% | 15 | 5 | 0 | 75.00% | 100.00% |
| `addArguments` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addAssociatedType` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addAsyncSpecifier` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addAttribute` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addCatchesBlocks` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addClass` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addConditionsReplacement` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addDataType` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addDeinitializer` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addElse` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addElseIf` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addElseIfConditionsReplacement` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addEnum` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addEnumCase` | 6 | 0 | 0 | 100.00% | 100.00% | 20 | 0 | 0 | 100.00% | 100.00% |
| `addFile` | 6 | 0 | 0 | 100.00% | 100.00% | 13 | 0 | 0 | 100.00% | 100.00% |
| `addGenericClause` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addImport` | 5 | 0 | 0 | 100.00% | 100.00% | 29 | 0 | 0 | 100.00% | 100.00% |
| `addInitializerClause` | 7 | 0 | 0 | 100.00% | 100.00% | 25 | 0 | 0 | 100.00% | 100.00% |
| `addMemberAccess` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addModifier` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addReturnType` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addSubFunction` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addSubscript` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addSwitchCase` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addThrowsSpecifier` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addTypeAlias` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `addWhereClause` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `changeAssociatedType` | 6 | 0 | 0 | 100.00% | 100.00% | 20 | 0 | 0 | 100.00% | 100.00% |
| `changeAsyncSpecifier` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `changeEnumCaseRawValue` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `changeExtensionDataType` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `changeParameterDataType` | 10 | 0 | 0 | 100.00% | 100.00% | 30 | 0 | 0 | 100.00% | 100.00% |
| `changeParameterInitializer` | 6 | 0 | 0 | 100.00% | 100.00% | 20 | 0 | 0 | 100.00% | 100.00% |
| `changeParameterIsVariadic` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `changeSwitchCaseAttribute` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `changeSwitchCasePattern` | 7 | 0 | 0 | 100.00% | 100.00% | 25 | 0 | 0 | 100.00% | 100.00% |
| `changeSwitchCaseWhereClause` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `changeSwitchSubject` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `changeThrowsSpecifier` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `changeWhereClause` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `classRename` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `enumRename` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `extractSubscript` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `extractSubtype` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `extractSupertype` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `fileRename` | 7 | 0 | 0 | 100.00% | 100.00% | 16 | 0 | 0 | 100.00% | 100.00% |
| `functionRename` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `infixLeftOperand` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `infixOperator` | 8 | 0 | 0 | 100.00% | 100.00% | 30 | 0 | 0 | 100.00% | 100.00% |
| `introduceDefer` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `makeParameterNameOptional` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `moveClass` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `moveFunction` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `moveProtocol` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `moveVariable` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `nameReplacement` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `protocolRename` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `pullUpFunction` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `pullUpVariable` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `pushDownFunction` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `pushDownVariable` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `refactorToEnumCasesWithParameters` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `refactorToEnumExtension` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `refactorToProtocol` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `refactorToProtocolExtension` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `refactorToTypeExtension` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeArguments` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeAssociatedType` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeAsyncSpecifier` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeAttribute` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeCatchesBlocks` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeClass` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeConditionsReplacement` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeConformedType` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeDataType` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeDeinitializer` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeElse` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeElseIf` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeElseIfConditionsReplacement` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeEnum` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeEnumCase` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeExtension` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeFile` | 5 | 0 | 0 | 100.00% | 100.00% | 10 | 0 | 0 | 100.00% | 100.00% |
| `removeGenericClause` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeImport` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeInitializerClause` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeMemberAccess` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeModifier` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeParameter` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeProtocol` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeReturnType` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeStruct` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeSubFunction` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeSubscript` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeSwitchCase` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeThrowsSpecifier` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeTypeAlias` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `removeWhereClause` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `renameAssociatedType` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `renameEnumCase` | 6 | 0 | 0 | 100.00% | 100.00% | 678 | 0 | 0 | 100.00% | 100.00% |
| `renameParameter` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `renameTypeAlias` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `reorderParameter` | 10 | 0 | 0 | 100.00% | 100.00% | 30 | 0 | 0 | 100.00% | 100.00% |
| `reorderSwitchCases` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `replaceCatchesBlocks` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `replaceConditions` | 7 | 0 | 0 | 100.00% | 100.00% | 25 | 0 | 0 | 100.00% | 100.00% |
| `replaceDataType` | 6 | 0 | 0 | 100.00% | 100.00% | 20 | 0 | 0 | 100.00% | 100.00% |
| `replaceElseIfConditions` | 8 | 0 | 0 | 100.00% | 100.00% | 30 | 0 | 0 | 100.00% | 100.00% |
| `replaceFunctionCall` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `replaceInitializerClause` | 15 | 0 | 0 | 100.00% | 100.00% | 681 | 0 | 0 | 100.00% | 100.00% |
| `replaceMemberAccess` | 6 | 0 | 0 | 100.00% | 100.00% | 20 | 0 | 0 | 100.00% | 100.00% |
| `replaceMultability` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |
| `structRename` | 7 | 0 | 0 | 100.00% | 100.00% | 645 | 0 | 0 | 100.00% | 100.00% |
| `throwExpr` | 5 | 0 | 0 | 100.00% | 100.00% | 15 | 0 | 0 | 100.00% | 100.00% |

The measurements describe this synthetic benchmark mix. The cases were also used to diagnose the detector changes, so these scores measure performance on this corpus. The corpus includes syntax-only async-specifier cases.

## Run artifacts

[Machine-readable metrics and intervals](finalized-scores/report.json) · [Per-comparison scores](finalized-scores/scores.jsonl) · [Raw-output index](comparisons.jsonl) · [Run manifest](manifest.json) · [Detector patch](miner.patch) · [Replay script](finalized-scores/rescore.py)

Score digest `787f2e19acebfa563ebdc245680f765763d52e2197882887955ecc09a4adbb88`
