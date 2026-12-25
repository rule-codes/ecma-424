import Product_Macro
public import Version

extension ECMA.`424` {
    @Memberwise
    public struct Tool: Sendable, Hashable {
        @Default(nil)
        public let vendor: String?
        @Default(nil)
        public let name: String?
        @Default(nil)
        public let version: Version.Opaque?
        @Default([])
        public let hashes: [ECMA.`424`.Hash]
        @Default([])
        public let externalReferences: [ECMA.`424`.Reference.External]
    }
}
