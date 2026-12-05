struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyAccept<T>(_ value: T) where T: Equatable { print(value) }
}

private struct LocalContextSlot { let localContextMinute: Int }
