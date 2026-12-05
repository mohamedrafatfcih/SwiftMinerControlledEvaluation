struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyAcknowledge() { print("ready") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
