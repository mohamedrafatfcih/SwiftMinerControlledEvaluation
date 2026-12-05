struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyLocate(row: Int, column: Int) { print(row, column) }
}

private struct LocalContextSlot { let localContextMinute: Int }
