struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyExecute(_ work: () throws -> Void) throws { try work() }
}

private enum LocalContextDeskStatus { case awaiting, processed }
