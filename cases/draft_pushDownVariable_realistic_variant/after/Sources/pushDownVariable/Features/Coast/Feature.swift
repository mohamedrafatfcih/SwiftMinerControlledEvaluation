class SurveyBase {}
class SurveyLeaf: SurveyBase { var surveyThreshold = 20 }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
