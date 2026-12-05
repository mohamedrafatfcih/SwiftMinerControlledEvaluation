struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyCost(_ seats: Int) -> Int { return surveyFee(seats) }
    func surveyFee(_ seats: Int) -> Int { let doubled = seats * 2; let fee = doubled + 9; return fee }
}

private struct LocalContextSlot { let localContextMinute: Int }
