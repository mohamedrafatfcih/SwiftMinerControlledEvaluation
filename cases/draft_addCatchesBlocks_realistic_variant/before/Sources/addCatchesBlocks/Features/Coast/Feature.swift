struct SurveyWorkflow {
    let surveyBatchLimit = 18
    enum SurveyFault: Error { case offline, timeout }
    func surveyWork(perform: () throws -> Void) { do { try perform() } catch { print(error) } }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
