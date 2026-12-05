class SurveyPlant {
    func surveyCapacity(_ rods: Int) -> Int { rods * 5 }
}
class SurveyReactor: SurveyPlant {
    func surveyStatus() -> String { "running" }
}

private struct LocalContextSlot { let localContextMinute: Int }
