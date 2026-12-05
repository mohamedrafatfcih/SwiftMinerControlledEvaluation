class SurveyVessel {
    func surveyAnchor() -> String { "secured" }
}
class SurveyCargoVessel: SurveyVessel {
    func surveyUnload(_ crates: Int) -> Int { crates * 5 }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
