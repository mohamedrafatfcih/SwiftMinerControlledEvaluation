struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyReading { var surveyGauge = 4; var surveyValue = 1{ didSet { print(oldValue) } } }
}

private enum LocalContextDeskStatus { case awaiting, processed }
