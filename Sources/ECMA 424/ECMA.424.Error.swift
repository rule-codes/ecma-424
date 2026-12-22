extension ECMA.`424` {
    public enum Error: Swift::Error, Equatable {
        case malformed
        case missing(String)
        case invalid(String)
        case unexpected(String)
        case duplicate(String)
    }
}

extension ECMA.`424`.Error: Swift.Hashable {}
