protocol SurveyStore { associatedtype Entry: Hashable; func surveyFirst() -> Entry }

private struct LocalContextSlot { let localContextMinute: Int }
