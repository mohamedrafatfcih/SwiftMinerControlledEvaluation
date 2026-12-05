struct SurveyWorkflow {
    let surveyBatchLimit = 18
    enum SurveyAlarm { case armed, sleeping }
}

private func localContextDispatchNote() { print("holding") }
