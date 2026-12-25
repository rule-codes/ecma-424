public import IETF_RFC_3339
import Product_Macro

extension ECMA.`424` {
    @Memberwise
    public struct Metadata: Sendable, Hashable {
        @Default(nil)
        public let timestamp: IETF.RFC.`3339`.DateTime?
        @Default([])
        public let lifecycles: [ECMA.`424`.Metadata.Lifecycle]
        @Default(nil)
        public let tools: ECMA.`424`.Metadata.Tools?
        @Default(nil)
        public let manufacturer: ECMA.`424`.Organization?
        @Default([])
        public let authors: [ECMA.`424`.Organization.Contact]
        @Default(nil)
        public let component: ECMA.`424`.Component?
        @Default(nil)
        public let supplier: ECMA.`424`.Organization?
        @Default([])
        public let licenses: [ECMA.`424`.License.Choice]
        @Default([])
        public let properties: [ECMA.`424`.Property]
    }
}
