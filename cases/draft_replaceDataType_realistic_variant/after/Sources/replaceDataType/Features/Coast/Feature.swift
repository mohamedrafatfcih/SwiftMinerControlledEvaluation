struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyResolve() { let surveyDepth: Double = 5; print(surveyDepth) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
