struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyScale(from start: Int) -> Int { start + 1 }
}

private enum LocalContextDeskStatus { case awaiting, processed }
