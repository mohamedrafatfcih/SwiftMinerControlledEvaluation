struct SurveyShelf { let surveyIdentifier: Int }
extension SurveyShelf { var surveyCapacity: Int { 16 } }

private enum LocalContextDeskStatus { case awaiting, processed }
