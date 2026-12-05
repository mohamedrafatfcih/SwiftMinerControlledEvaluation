struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(surveyAccept: (Int) -> Void, surveyReject: (Int) -> Void) { surveyReject(3) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
