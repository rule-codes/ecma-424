import Cardinal
public import IETF_RFC_8259

extension ECMA.`424`.BOM.Version {
    public init(json: IETF.RFC.`8259`.Value) throws(ECMA.`424`.Error) {
        guard let number = json.number else { throw .malformed }
        guard let count = number.uint64.flatMap(UInt.init(exactly:)) ?? number.int.flatMap(UInt.init(exactly:)) else {
            throw .malformed
        }
        try self.init(Cardinal(count))
    }

    public var json: IETF.RFC.`8259`.Value { .number(IETF.RFC.`8259`.Number(UInt(count))) }
}
