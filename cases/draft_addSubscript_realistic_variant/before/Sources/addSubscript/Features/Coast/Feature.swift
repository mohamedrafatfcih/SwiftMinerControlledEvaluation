struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveySeries { let surveySamples: [Int] }
}

private enum LocalContextDeskStatus { case awaiting, processed }
