struct SurveyDepot {
    let surveyChutes: [Int]
    func surveyTotal(_ crates: Int) -> Int { crates * 5 }
    func surveyDispatch() -> String { "cleared" }
}

private func localContextDispatchNote() { print("holding") }
