struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyLimit(_ value: Int) -> Int { if value < 0 { return 0 } else if value > 8, value < 16 { return 1 }; return 2 }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
