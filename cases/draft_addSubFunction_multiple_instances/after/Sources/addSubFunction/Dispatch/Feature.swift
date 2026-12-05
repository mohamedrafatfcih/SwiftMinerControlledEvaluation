struct OutboundWorkflow {
    let outboundBatchLimit = 18
    func outboundRollup(_ count: Int) { func outboundPreview(_ n: Int) { print(n + 3) }; outboundPreview(count); print(count) }
}

private struct LocalContextRetryPolicy { let localContextDelay: Int = 4 }
