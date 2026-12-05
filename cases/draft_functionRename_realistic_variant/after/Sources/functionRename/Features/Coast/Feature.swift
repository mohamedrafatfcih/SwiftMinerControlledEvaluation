struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyFootprint(_ width: Int, height: Int) -> Int { width * height }
}

private enum LocalContextDeskStatus { case awaiting, processed }
