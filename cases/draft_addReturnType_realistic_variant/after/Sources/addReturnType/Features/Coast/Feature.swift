struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyAcknowledge() -> Void { print("ready") }
}

private enum LocalContextDeskStatus { case awaiting, processed }
