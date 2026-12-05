enum SurveySignal { case go, hold }
func surveyMayProceed(_ signal: SurveySignal) -> Bool { signal == .go }

private func localContextDispatchNote() { print("holding") }
