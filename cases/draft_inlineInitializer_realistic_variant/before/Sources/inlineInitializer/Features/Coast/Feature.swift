struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyTicket {
        var surveyCode: Int
        init(row: Int, seat: Int) { let bucket = row * 100; surveyCode = bucket + seat }
        func surveyRaw() -> Int { surveyCode }
    }
    func surveyAssign(_ row: Int, _ seat: Int) -> SurveyTicket { return SurveyTicket(row: row, seat: seat) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
