struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyLegacy() {}
    func surveyCurrent() {}
}

private enum LocalContextDeskStatus { case awaiting, processed }
