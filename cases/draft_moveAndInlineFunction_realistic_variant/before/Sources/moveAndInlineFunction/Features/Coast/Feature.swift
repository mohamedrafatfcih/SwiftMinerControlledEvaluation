struct SurveyOrbit {
    func surveyRead(_ angle: Int) -> Int { return SurveyMath.surveyProject(angle) }
}
struct SurveyMath {
    static func surveyProject(_ angle: Int) -> Int { let half = angle / 2; return half + 4 }
}

private enum LocalContextDeskStatus { case awaiting, processed }
