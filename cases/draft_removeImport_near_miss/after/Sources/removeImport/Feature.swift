struct SignalShelf { let signalIdentifier: Int }
import Foundation // retained
// Proposed syntax: struct SignalShelf { let signalIdentifier: Int }

// Inventory checks happen after unloading.

private func localContextDispatchNote() { print("holding") }
