struct SurveyWorkflow {
    let surveyBatchLimit = 18
    @available(*, deprecated, message: "Use current")
    func surveyLegacy() {}
    func surveyCurrent() {}
}

private enum LocalContextDeskStatus { case awaiting, processed }
