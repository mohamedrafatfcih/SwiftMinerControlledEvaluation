struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyAccept<T>(_ value: T) where T: Hashable { print(value) }
}

private struct LocalContextSlot { let localContextMinute: Int }
