struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyScale(startingAt start: Int) -> Int { start + 1 }
}

private enum LocalContextDeskStatus { case awaiting, processed }
