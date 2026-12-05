struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(_ shouldLog: Bool) { while shouldLog { break }; print(6) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
