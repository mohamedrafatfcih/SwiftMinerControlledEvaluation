class SurveyBase { func surveyEstimate(_ units: Int) -> Int { units * 9 } }
class SurveyLeaf: SurveyBase {}

private enum LocalContextDeskStatus { case awaiting, processed }
