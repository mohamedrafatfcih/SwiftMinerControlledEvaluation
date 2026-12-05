struct SurveyBay {
    func surveyPack(_ count: Int) -> Int { let trays = count * 4; let spare = trays + 2; return spare }
}
struct SurveyCapacity {}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
