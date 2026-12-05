struct SurveyRegistryAnchor { let surveyRelease: Int }
struct SurveyRoute { let surveyStops: [Int] }
enum SurveyPermit { case pending, issued }

private enum LocalContextDeskStatus { case awaiting, processed }
