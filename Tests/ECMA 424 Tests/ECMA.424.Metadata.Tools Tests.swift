import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.Metadata.Tools Tests` {}

extension `ECMA.424.Metadata.Tools Tests` {

    @Test
    func `legacy tools are written as a list`() throws {
        let json: IETF.RFC.`8259`.Value = [
            [
                "vendor": "Vendor",
                "name": "tool",
                "version": "1.0",
                "hashes": [["alg": "MD5", "content": "3942447fac867ae5cdb3229b658f4d48"]],
                "externalReferences": [["url": "https://example.com", "type": "website"]],
            ]
        ]
        #expect(try ECMA.`424`.Metadata.Tools(json: json).json == json)
    }
}

extension `ECMA.424.Metadata.Tools Tests` {

    @Test
    func `tools that are neither a list nor an object are malformed`() {
        #expect(throws: ECMA.`424`.Error.malformed) { try ECMA.`424`.Metadata.Tools(json: "tool") }
    }

    @Test
    func `a legacy tool that is not an object is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("tools")) { try ECMA.`424`.Metadata.Tools(json: ["tool"]) }
    }
}
