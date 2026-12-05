struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyLocate(column: Int, row: Int) { print(row, column) }
}

private struct LocalContextSlot { let localContextMinute: Int }
