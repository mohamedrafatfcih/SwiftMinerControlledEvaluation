struct SurveyWorkflow {
    let surveyBatchLimit = 18
    func surveyWork(open: () throws -> Int) throws { _ = try? open() }
}

private func localContextDispatchNote() { print("holding") }
