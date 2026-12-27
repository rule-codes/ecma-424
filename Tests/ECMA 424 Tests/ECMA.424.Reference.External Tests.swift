import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.Reference.External Tests` {}

extension `ECMA.424.Reference.External Tests` {

    @Test
    func `every member is read and written`() throws {
        let json: IETF.RFC.`8259`.Value = [
            "url": "https://example.com",
            "comment": "The site.",
            "type": "website",
            "hashes": [["alg": "MD5", "content": "3942447fac867ae5cdb3229b658f4d48"]],
            "properties": [["name": "origin", "value": "manifest"]],
        ]
        #expect(try ECMA.`424`.Reference.External(json: json).json == json)
    }
}

extension `ECMA.424.Reference.External Tests` {

    @Test
    func `the url and the type are required`() {
        #expect(throws: ECMA.`424`.Error.missing("url")) { try ECMA.`424`.Reference.External(json: ["type": "website"]) }
        #expect(throws: ECMA.`424`.Error.missing("type")) { try ECMA.`424`.Reference.External(json: ["url": "https://example.com"]) }
    }

    @Test
    func `an unknown type is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("type")) {
            try ECMA.`424`.Reference.External(json: ["url": "https://example.com", "type": "homepage"])
        }
    }
}
