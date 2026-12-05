struct SurveyBay {
    func surveyPack(_ count: Int) -> Int { return SurveyCapacity.surveyRequired(count) }
}
struct SurveyCapacity {
    static func surveyRequired(_ count: Int) -> Int { let trays = count * 4; let spare = trays + 2; return spare }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
