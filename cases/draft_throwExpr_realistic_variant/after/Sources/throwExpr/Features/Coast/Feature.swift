struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(_ first: any Error, _ second: any Error) throws { throw second }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
