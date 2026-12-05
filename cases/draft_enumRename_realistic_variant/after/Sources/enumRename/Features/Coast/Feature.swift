struct SurveyWorkflow {
    let surveyBatchLimit = 18
    enum SurveyLanding { case scheduled; case delayed(minutes: Int) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
