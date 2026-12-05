protocol SurveyAnnounceable {}
struct SurveyMessenger: SurveyAnnounceable {}
extension SurveyAnnounceable { func surveySay() { print("arriving") } }

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
