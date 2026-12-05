struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyPrice(_ units: Int) -> Int { return surveyRate(units) }
    func surveyRate(_ units: Int) -> Int { let base = units * 3; let fee = base + 1; return fee }
}

private enum LocalContextDeskStatus { case awaiting, processed }
