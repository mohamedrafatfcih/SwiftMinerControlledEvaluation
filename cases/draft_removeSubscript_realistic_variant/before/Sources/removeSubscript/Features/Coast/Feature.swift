struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveySeries { let surveySamples: [Int]; subscript(index: Int) -> Int { surveySamples[index] } }
}

private func localContextDispatchNote() { print("holding") }
