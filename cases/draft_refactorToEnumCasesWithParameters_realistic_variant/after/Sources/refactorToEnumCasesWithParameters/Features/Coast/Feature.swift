enum SurveyMessage { case quote(amount: Int) }
func surveyMakeQuote(_ amount: Int) -> SurveyMessage { .quote(amount: amount) }

private struct LocalContextSlot { let localContextMinute: Int }
