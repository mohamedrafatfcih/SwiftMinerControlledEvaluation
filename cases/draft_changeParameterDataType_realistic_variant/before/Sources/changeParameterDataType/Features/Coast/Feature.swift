struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyDraw(level: Int) { print(level) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
