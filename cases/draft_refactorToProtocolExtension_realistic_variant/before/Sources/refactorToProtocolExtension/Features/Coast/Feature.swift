protocol SurveyAnnounceable {}
struct SurveyMessenger: SurveyAnnounceable { func surveySay() { print("arriving") } }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
