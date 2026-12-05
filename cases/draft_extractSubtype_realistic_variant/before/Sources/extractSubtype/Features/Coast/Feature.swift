class SurveyVessel {
    func surveyUnload(_ crates: Int) -> Int { crates * 5 }
    func surveyAnchor() -> String { "secured" }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
