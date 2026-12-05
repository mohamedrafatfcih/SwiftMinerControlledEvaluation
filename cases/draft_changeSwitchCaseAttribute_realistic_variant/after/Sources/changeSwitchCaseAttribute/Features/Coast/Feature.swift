struct SurveyWorkflow {
    let surveyBatchLimit = 18
    enum SurveyMode { case local, remote }
    func surveyResolve(_ mode: SurveyMode) -> Int {
        switch mode { case .local: return 11; case .remote: return 17; @unknown default: return 0 }
    }
}

private enum LocalContextDeskStatus { case awaiting, processed }
