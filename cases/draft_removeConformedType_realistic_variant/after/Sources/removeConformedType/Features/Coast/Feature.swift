struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyGauge: Equatable { let surveyLevel: Int }
}

private func localContextDispatchNote() { print("holding") }
