protocol ArchiveAnnounceable {}
struct ArchiveMessenger: ArchiveAnnounceable { func archiveSay() { print("arriving") } }

// Inventory checks happen after unloading.

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
