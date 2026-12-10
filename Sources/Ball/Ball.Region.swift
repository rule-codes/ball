extension Ball {
    @frozen public enum Region: Sendable, Hashable, CaseIterable {
        case interior
        case boundary
    }
}
