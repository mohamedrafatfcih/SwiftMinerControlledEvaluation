struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyShelf { let surveyIdentifier: Int }
}

private enum LocalContextDeskStatus { case awaiting, processed }
