struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyMark<T: Hashable>(_ value: T) { print(value) }
}

private func localContextDispatchNote() { print("holding") }
