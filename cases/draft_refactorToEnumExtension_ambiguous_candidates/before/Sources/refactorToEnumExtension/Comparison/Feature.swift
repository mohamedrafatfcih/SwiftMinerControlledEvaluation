enum AlternateSignal { case go, hold }
func alternateMayProceed(_ signal: AlternateSignal) -> Bool { signal == .go }
