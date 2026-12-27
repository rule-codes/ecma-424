import Cardinal
import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.BOM.Version Tests` {}

extension `ECMA.424.BOM.Version Tests` {

    @Test
    func `the largest version is written and read as itself`() throws {
        let largest = try ECMA.`424`.BOM.Version(.max)
        #expect(largest.json.number?.uint64 == .max)
        #expect(try ECMA.`424`.BOM.Version(json: largest.json) == largest)
    }

    @Test
    func `versions around the largest signed number are written and read as themselves`() throws {
        for number: UInt in [UInt(Int.max) - 1, UInt(Int.max), UInt(Int.max) + 1, UInt.max - 1] {
            let version = try ECMA.`424`.BOM.Version(Cardinal(number))
            #expect(version.json.number?.description == String(number))
            #expect(try ECMA.`424`.BOM.Version(json: version.json) == version)
        }
    }

    @Test
    func `a version orders by its count, and not before itself`() throws {
        let first = ECMA.`424`.BOM.Version.first
        #expect(try first < first.successor())
        #expect(!(first < first))
    }
}

extension `ECMA.424.BOM.Version Tests` {

    @Test
    func `a version that is no whole number is refused`() {
        #expect(throws: ECMA.`424`.Error.malformed) { try ECMA.`424`.BOM.Version(json: "1") }
        #expect(throws: ECMA.`424`.Error.malformed) { try ECMA.`424`.BOM.Version(json: 1.5) }
        #expect(throws: ECMA.`424`.Error.malformed) { try ECMA.`424`.BOM.Version(json: -1) }
    }
}
