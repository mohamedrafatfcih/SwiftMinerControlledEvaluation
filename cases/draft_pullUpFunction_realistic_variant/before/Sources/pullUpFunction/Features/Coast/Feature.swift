class SurveyBase {}
class SurveyLeaf: SurveyBase { func surveyEstimate(_ units: Int) -> Int { units * 9 } }

private struct LocalContextSlot { let localContextMinute: Int }
