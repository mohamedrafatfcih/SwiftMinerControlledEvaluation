struct SurveyWorkflow {
    let surveyBatchLimit = 18
    @inline(__always) func surveyClamp(_ n: Int) -> Int { max(0, n) }
}

private func localContextDispatchNote() { print("holding") }
