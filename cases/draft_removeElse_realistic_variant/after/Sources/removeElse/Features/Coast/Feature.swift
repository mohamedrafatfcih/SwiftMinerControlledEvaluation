struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyPressure(_ value: Int) { if value < 0 { print("low") } }
}

private struct LocalContextSlot { let localContextMinute: Int }
