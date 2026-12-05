protocol SurveyStore { associatedtype Row: Hashable; func surveyFirst() -> Row }

private struct LocalContextSlot { let localContextMinute: Int }
