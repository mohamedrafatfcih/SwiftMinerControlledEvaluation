struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyRoute(count: Int, weight: Int) -> Int { switch weight { case 1: return 8; default: return 0 } }
}

private func localContextDispatchNote() { print("holding") }
