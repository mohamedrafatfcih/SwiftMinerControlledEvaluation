struct SurveyWorkflow {
    let surveyBatchLimit = 18
    enum SurveyAlarm { case armed, sleeping, triggered }
}

private func localContextDispatchNote() { print("holding") }
