protocol SurveyNetPrice { func surveyNet() -> Int }
struct SurveyPrice: SurveyNetPrice { func surveyNet() -> Int { 31 } }

private enum LocalContextDeskStatus { case awaiting, processed }
