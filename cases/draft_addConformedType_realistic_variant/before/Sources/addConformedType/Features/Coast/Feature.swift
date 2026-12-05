struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyGauge: Equatable { let surveyLevel: Int }
}

private enum LocalContextDeskStatus { case awaiting, processed }
