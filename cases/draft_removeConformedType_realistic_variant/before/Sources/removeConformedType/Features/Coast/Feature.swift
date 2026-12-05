struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyGauge: Equatable, Hashable { let surveyLevel: Int }
}

private func localContextDispatchNote() { print("holding") }
