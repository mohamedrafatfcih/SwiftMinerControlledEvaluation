struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyCrate {
        var surveyUnits: Int
        var surveyWeight: Int
        init(units: Int) { let padded = units + 2; let weight = padded * 3; surveyUnits = padded; surveyWeight = weight }
    }
    func surveyMakeCrate(_ units: Int) -> SurveyCrate { return SurveyCrate(units: units) }
}

private func localContextDispatchNote() { print("holding") }
