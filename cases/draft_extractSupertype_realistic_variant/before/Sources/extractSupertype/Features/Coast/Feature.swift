class SurveyReactor {
    func surveyCapacity(_ rods: Int) -> Int { rods * 5 }
    func surveyStatus() -> String { "running" }
}

private struct LocalContextSlot { let localContextMinute: Int }
