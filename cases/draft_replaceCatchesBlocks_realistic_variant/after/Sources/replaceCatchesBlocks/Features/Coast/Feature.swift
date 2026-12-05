struct SurveyWorkflow {
    let surveyBatchLimit = 18
    enum SurveyFault: Error { case offline, timeout }
    func surveyWork(perform: () throws -> Void) { do { try perform() } catch SurveyFault.timeout { print("timeout") } catch { print(error) } }
}

private struct LocalContextSlot { let localContextMinute: Int }
