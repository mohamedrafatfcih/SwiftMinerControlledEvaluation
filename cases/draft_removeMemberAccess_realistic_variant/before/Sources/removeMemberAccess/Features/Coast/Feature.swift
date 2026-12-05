struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(_ tray: [Int]) { print(tray.count) }
}

private func localContextDispatchNote() { print("holding") }
