struct SurveyDepot {
    func surveyDispatch() -> String { "cleared" }
}
struct SurveyDepotRouting {
    let surveyChutes: [Int]
    func surveyTotal(_ crates: Int) -> Int { crates * 5 }
}

private func localContextDispatchNote() { print("holding") }
