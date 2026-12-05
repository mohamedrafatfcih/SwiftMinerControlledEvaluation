enum SurveyMessage { case quote }
func surveyMakeQuote(_ amount: Int) -> (SurveyMessage, [String: Int]) { (.quote, ["amount": amount]) }

private struct LocalContextSlot { let localContextMinute: Int }
