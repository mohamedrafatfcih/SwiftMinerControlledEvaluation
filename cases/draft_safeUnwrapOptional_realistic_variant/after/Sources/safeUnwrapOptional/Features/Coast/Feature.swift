struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyLoad(_ value: Int?) -> Int { guard let cargo = value else { return 4 }; return cargo + 4 }
}

private enum LocalContextDeskStatus { case awaiting, processed }
