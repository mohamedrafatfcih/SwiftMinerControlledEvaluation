struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyLoad(_ value: Int?) -> Int { let cargo = value!; return cargo + 4 }
}

private enum LocalContextDeskStatus { case awaiting, processed }
