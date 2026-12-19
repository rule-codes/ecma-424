public import Version

extension ECMA.`424` {
    public struct Tool: Sendable, Hashable {
        public let vendor: String?
        public let name: String?
        public let version: Version.Opaque?
        public let hashes: [ECMA.`424`.Hash]
        public let externalReferences: [ECMA.`424`.Reference.External]

        public init(
            vendor: String? = nil,
            name: String? = nil,
            version: Version.Opaque? = nil,
            hashes: [ECMA.`424`.Hash] = [],
            externalReferences: [ECMA.`424`.Reference.External] = []
        ) {
            self.vendor = vendor
            self.name = name
            self.version = version
            self.hashes = hashes
            self.externalReferences = externalReferences
        }
    }
}
