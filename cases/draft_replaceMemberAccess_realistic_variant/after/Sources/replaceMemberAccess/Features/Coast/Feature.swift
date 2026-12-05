struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(_ tray: [Int]) { print(tray.capacity) }
}

private enum LocalContextDeskStatus { case awaiting, processed }
