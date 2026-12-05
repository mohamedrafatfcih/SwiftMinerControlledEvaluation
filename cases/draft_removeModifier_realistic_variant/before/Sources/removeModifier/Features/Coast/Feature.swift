struct SurveyWorkflow {
    let surveyBatchLimit = 18
    private func surveyPreview() { print("preview") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
