class SurveyBase { var surveyThreshold = 20 }
class SurveyLeaf: SurveyBase {}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
