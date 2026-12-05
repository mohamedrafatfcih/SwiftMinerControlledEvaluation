struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyDraw(level: Double) { print(level) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
