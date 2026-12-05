struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyTicket {
        var surveyCode: Int
        func surveyRaw() -> Int { surveyCode }
    }
    func surveyAssign(_ row: Int, _ seat: Int) -> SurveyTicket { let bucket = row * 100; let code = bucket + seat; return SurveyTicket(surveyCode: code) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
