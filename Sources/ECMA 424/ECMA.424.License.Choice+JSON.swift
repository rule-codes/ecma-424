public import IETF_RFC_8259

extension ECMA.`424`.License.Choice {
    static let keys: Set<String> = ["license"]

    public init(json: IETF.RFC.`8259`.Value) throws(ECMA.`424`.Error) {
        if let license = json.object?["license"] {
            _ = try ECMA.`424`.Members(json, known: Self.keys)
            self = .license(try ECMA.`424`.Members.within("license", license, ECMA.`424`.License.init(json:)))
        } else {
            self = .expression(try ECMA.`424`.License.Expression(json: json))
        }
    }

    public var json: IETF.RFC.`8259`.Value {
        switch self {
        case .license(let license): ECMA.`424`.Members.object([("license", license.json)])
        case .expression(let expression): expression.json
        }
    }
}
