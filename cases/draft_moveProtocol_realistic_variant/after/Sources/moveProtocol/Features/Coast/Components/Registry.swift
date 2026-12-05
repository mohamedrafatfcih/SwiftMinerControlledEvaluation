struct SurveyRegistryAnchor { let surveyRelease: Int }
protocol SurveyLoadable { func surveyLoad() -> Int }

private enum LocalContextDeskStatus { case awaiting, processed }
