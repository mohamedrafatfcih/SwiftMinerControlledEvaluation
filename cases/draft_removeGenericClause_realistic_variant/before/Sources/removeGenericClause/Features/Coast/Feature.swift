struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyToken<T>(_ value: T.Type) { print("token") }
}

private struct LocalContextSlot { let localContextMinute: Int }
