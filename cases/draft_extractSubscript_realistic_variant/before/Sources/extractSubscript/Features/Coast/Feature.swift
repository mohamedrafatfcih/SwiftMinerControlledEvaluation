struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyTemperatureLog {
        let surveyValues: [Int]
        func surveyRead(day: Int) -> Int { let raw = surveyValues[day]; let normalized = raw + 5; return normalized }
    }
}

private enum LocalContextDeskStatus { case awaiting, processed }
