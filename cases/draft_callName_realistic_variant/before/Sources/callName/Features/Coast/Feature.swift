struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(surveyAccept: (Int) -> Void, surveyReject: (Int) -> Void) { surveyAccept(3) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
