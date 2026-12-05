struct SurveyWorkflow {
    let surveyBatchLimit = 18
    struct SurveyCrate { var surveyUnits: Int; var surveyWeight: Int }
    func surveyMakeCrate(_ units: Int) -> SurveyCrate { let padded = units + 2; let weight = padded * 3; return SurveyCrate(surveyUnits: padded, surveyWeight: weight) }
}

private func localContextDispatchNote() { print("holding") }
