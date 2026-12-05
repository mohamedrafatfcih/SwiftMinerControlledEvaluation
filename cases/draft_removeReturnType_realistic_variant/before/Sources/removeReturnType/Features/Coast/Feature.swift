struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyAcknowledge() -> Void { print("ready") }
}

private func localContextDispatchNote() { print("holding") }
