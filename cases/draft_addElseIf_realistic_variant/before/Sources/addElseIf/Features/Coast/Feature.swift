struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyPressure(_ value: Int) { if value < 0 { print("low") } }
}

private enum LocalContextDeskStatus { case awaiting, processed }
