struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyLimit(_ value: Int) -> Int { if value >= 10 && value < 16 { return 1 }; return 2 }
}

private func localContextDispatchNote() { print("holding") }
