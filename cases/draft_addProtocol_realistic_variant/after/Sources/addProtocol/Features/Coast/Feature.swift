struct SurveyShelf { let surveyIdentifier: Int }
protocol SurveyReadable { var surveyText: String { get } }

private func localContextDispatchNote() { print("holding") }
