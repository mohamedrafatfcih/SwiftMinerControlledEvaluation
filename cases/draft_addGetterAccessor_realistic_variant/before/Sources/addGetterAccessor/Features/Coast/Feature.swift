struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyReading { var surveyGauge = 4; var surveyValue: Int { surveyGauge } }
}

private enum LocalContextDeskStatus { case awaiting, processed }
