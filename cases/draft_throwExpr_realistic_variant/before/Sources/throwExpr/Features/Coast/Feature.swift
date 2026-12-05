struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(_ first: any Error, _ second: any Error) throws { throw first }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
