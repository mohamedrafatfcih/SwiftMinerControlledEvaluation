enum SurveySignal { case go, hold }
extension SurveySignal { var surveyIsGo: Bool { self == .go } }
func surveyMayProceed(_ signal: SurveySignal) -> Bool { signal.surveyIsGo }

private func localContextDispatchNote() { print("holding") }
