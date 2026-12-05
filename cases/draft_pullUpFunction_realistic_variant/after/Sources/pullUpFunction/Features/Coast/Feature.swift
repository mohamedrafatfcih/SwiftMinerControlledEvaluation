class SurveyBase { func surveyEstimate(_ units: Int) -> Int { units * 9 } }
class SurveyLeaf: SurveyBase {}

private struct LocalContextSlot { let localContextMinute: Int }
