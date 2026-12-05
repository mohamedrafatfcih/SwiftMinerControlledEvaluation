struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyRefresh() { print("cache") }
}

private func localContextDispatchNote() { print("holding") }
