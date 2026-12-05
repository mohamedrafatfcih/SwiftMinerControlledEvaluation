struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyAcknowledge() { print("ready") }
}

private func localContextDispatchNote() { print("holding") }
