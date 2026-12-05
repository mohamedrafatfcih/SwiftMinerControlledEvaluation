class SurveyBase {}
class SurveyLeaf: SurveyBase { func surveyEstimate(_ units: Int) -> Int { units * 9 } }

private enum LocalContextDeskStatus { case awaiting, processed }
