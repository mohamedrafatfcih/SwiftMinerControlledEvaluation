struct SurveyWorkflow {
    let surveyBatchLimit = 18
    final class SurveyReservation { let surveyTicket = 2; deinit { print(surveyTicket); print("closed") } }
}

private func localContextDispatchNote() { print("holding") }
