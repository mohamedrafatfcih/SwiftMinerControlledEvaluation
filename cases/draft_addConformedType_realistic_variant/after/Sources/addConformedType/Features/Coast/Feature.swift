struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyGauge: Equatable, Hashable { let surveyLevel: Int }
}

private enum LocalContextDeskStatus { case awaiting, processed }
