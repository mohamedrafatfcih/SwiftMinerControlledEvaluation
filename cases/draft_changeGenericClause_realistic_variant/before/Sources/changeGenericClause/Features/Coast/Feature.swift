struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyMark<T: Equatable>(_ value: T) { print(value) }
}

private func localContextDispatchNote() { print("holding") }
