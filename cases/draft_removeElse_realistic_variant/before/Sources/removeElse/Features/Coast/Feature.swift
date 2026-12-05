struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyPressure(_ value: Int) { if value < 0 { print("low") } else { print("queued") } }
}

private struct LocalContextSlot { let localContextMinute: Int }
