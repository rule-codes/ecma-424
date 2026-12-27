import Byte
import Cardinal
import ECMA_424
import IETF_RFC_3987
import IETF_RFC_8259
import ISO_5962_License_Expression
import Testing

enum `ECMA.424.BOM Tests` {}

extension `ECMA.424.BOM Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `ECMA.424.BOM Tests`.Test.Unit {

    @Test
    func `a built BOM serializes the required members and round-trips`() throws {
        let digest = [Byte](repeating: Byte(bitPattern: 0xAB), count: 32)
        let component = try ECMA.`424`.Component(
            kind: .library,
            reference: try ECMA.`424`.Reference("pkg:swift/swift-ietf/swift-rfc-8259@main"),
            name: "swift-rfc-8259",
            hashes: [try ECMA.`424`.Hash(algorithm: .sha256, content: digest)],
            licenses: [.expression(ECMA.`424`.License.Expression(.simple(.license("Apache-2.0"))))],
            externalReferences: [
                ECMA.`424`.Reference.External(url: try IETF.RFC.`3987`.IRI.Reference("https://github.com/rule-codes/ietf-rfc-8259"), kind: .vcs)
            ]
        )
        let bom = try ECMA.`424`.BOM(components: [component])
        #expect(bom.json["bomFormat"] == "CycloneDX")
        #expect(bom.json["specVersion"] == "1.7")
        #expect(bom.json["components"]?[0]?["hashes"]?[0]?["content"] == .string(String(repeating: "ab", count: 32)))
        #expect(try ECMA.`424`.BOM(json: bom.json) == bom)
    }
}

extension `ECMA.424.BOM Tests`.Test.Unit {

    @Test
    func `the BOM version defaults to one and is incremented by one`() throws {
        let bom = try ECMA.`424`.BOM()
        #expect(bom.version == .first)
        #expect(bom.json["version"] == 1)
        let next = try bom.version.successor()
        #expect(next > bom.version)
        #expect(next.json == 2)
        #expect(try ECMA.`424`.BOM.Version(json: 2) == next)
    }

    @Test
    func `the largest BOM version has no successor`() throws {
        let largest = try ECMA.`424`.BOM.Version(.max)
        #expect(throws: Cardinal.Error.overflow) { try largest.successor() }
    }
}

extension `ECMA.424.BOM Tests`.Test.`Edge Case` {

    @Test
    func `an external reference may be an IRI with non-ASCII characters or a relative reference`() throws {
        for url in ["https://example.com/寿司", "docs/license.txt"] {
            let reference = try ECMA.`424`.Reference.External(json: ["url": .string(url), "type": "website"])
            #expect(reference.url.value == url)
            #expect(reference.json["url"] == .string(url))
        }
    }

    @Test
    func `an external reference url must be an IRI reference`() {
        #expect(throws: ECMA.`424`.Error.invalid("url")) {
            try ECMA.`424`.Reference.External(json: ["url": "1a:b", "type": "website"])
        }
    }

    @Test
    func `the required members are required`() {
        #expect(throws: ECMA.`424`.Error.missing("bomFormat")) { try ECMA.`424`.BOM(json: ["specVersion": "1.7"]) }
        #expect(throws: ECMA.`424`.Error.missing("specVersion")) { try ECMA.`424`.BOM(json: ["bomFormat": "CycloneDX"]) }
    }

    @Test
    func `a member the schema does not define is refused`() {
        #expect(throws: ECMA.`424`.Error.unexpected("bomformat")) {
            try ECMA.`424`.BOM(json: ["bomFormat": "CycloneDX", "specVersion": "1.7", "bomformat": "CycloneDX"])
        }
    }

    @Test
    func `a document that is not an object is malformed`() {
        #expect(throws: ECMA.`424`.Error.malformed) { try ECMA.`424`.BOM(json: ["bomFormat", "CycloneDX"]) }
    }

    @Test
    func `a negative BOM version is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("version")) {
            try ECMA.`424`.BOM(json: ["bomFormat": "CycloneDX", "specVersion": "1.7", "version": -1])
        }
    }

    @Test
    func `the BOM version starts at one`() {
        #expect(throws: ECMA.`424`.Error.invalid("version")) {
            try ECMA.`424`.BOM(json: ["bomFormat": "CycloneDX", "specVersion": "1.7", "version": 0])
        }
    }

    @Test
    func `an uppercase serial number is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("serialNumber")) {
            try ECMA.`424`.BOM(json: [
                "bomFormat": "CycloneDX", "specVersion": "1.7", "serialNumber": "urn:uuid:3E671687-395B-41F5-A30F-A58921A69B79",
            ])
        }
    }

    @Test
    func `a serial number that is not text or has no urn prefix is refused`() {
        for serial: IETF.RFC.`8259`.Value in [1, "3e671687-395b-41f5-a30f-a58921a69b79"] {
            #expect(throws: ECMA.`424`.Error.invalid("serialNumber")) {
                try ECMA.`424`.BOM(json: ["bomFormat": "CycloneDX", "specVersion": "1.7", "serialNumber": serial])
            }
        }
    }

    @Test
    func `a license expression that does not parse is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("expression")) {
            try ECMA.`424`.License.Choice(json: ["expression": "MIT AND"])
        }
    }

    @Test
    func `uppercase hash content is read and written lowercase`() throws {
        let hash = try ECMA.`424`.Hash(json: ["alg": "MD5", "content": "3942447FAC867AE5CDB3229B658F4D48"])
        #expect(hash.json["content"] == "3942447fac867ae5cdb3229b658f4d48")
    }

    @Test
    func `duplicate components are refused`() throws {
        let component = try ECMA.`424`.Component(kind: .library, name: "a")
        #expect(throws: ECMA.`424`.Error.duplicate("components")) { try ECMA.`424`.BOM(components: [component, component]) }
    }

    @Test
    func `duplicate dependsOn references are refused`() throws {
        let reference = try ECMA.`424`.Reference("a")
        #expect(throws: ECMA.`424`.Error.duplicate("dependsOn")) {
            try ECMA.`424`.Dependency(ref: reference, dependsOn: [reference, reference])
        }
    }
}
