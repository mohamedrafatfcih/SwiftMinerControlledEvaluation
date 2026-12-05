struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyShelf { let surveyIdentifier: Int }
    struct SurveyRack { let surveyRows: [Int] }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
