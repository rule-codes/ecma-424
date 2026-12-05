public import IETF_RFC_6531

extension ECMA.`424`.Organization {
    public struct Contact: Sendable, Hashable {
        public let reference: ECMA.`424`.Reference?
        public let name: String?
        public let email: IETF.RFC.`6531`.Mailbox?
        public let phone: String?

        public init(
            reference: ECMA.`424`.Reference? = nil,
            name: String? = nil,
            email: IETF.RFC.`6531`.Mailbox? = nil,
            phone: String? = nil
        ) {
            self.reference = reference
            self.name = name
            self.email = email
            self.phone = phone
        }
    }
}
