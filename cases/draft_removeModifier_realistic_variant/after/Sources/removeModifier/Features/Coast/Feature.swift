struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyPreview() { print("preview") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
