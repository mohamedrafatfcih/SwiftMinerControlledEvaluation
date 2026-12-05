struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyShelf { let surveyIdentifier: Int }
    func surveyRotate(_ angle: Int) -> Int { angle % 360 }
}

private enum LocalContextDeskStatus { case awaiting, processed }
