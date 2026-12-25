public import IETF_RFC_3987
import Product_Macro

extension ECMA.`424`.Reference {
    @Memberwise
    public struct External: Sendable, Hashable {
        public let url: IETF.RFC.`3987`.IRI.Reference
        public let kind: ECMA.`424`.Reference.External.Kind
        @Default(nil)
        public let comment: String?
        @Default([])
        public let hashes: [ECMA.`424`.Hash]
        @Default([])
        public let properties: [ECMA.`424`.Property]
    }
}
