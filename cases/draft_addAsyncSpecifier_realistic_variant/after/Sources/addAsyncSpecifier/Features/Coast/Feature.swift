struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyRefresh() async { print("cache") }
}

private func localContextDispatchNote() { print("holding") }
