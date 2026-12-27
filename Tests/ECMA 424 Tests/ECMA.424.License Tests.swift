import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.License Tests` {}

extension `ECMA.424.License Tests` {

    @Test
    func `every member is read and written`() throws {
        let json: IETF.RFC.`8259`.Value = [
            "bom-ref": "a",
            "name": "Own License",
            "acknowledgement": "declared",
            "text": ["content": "The text."],
            "url": "https://example.com/license",
            "properties": [["name": "origin", "value": "manifest"]],
        ]
        #expect(try ECMA.`424`.License(json: json).json == json)
    }
}

extension `ECMA.424.License Tests` {

    @Test
    func `a license has an id or a name, not both`() {
        #expect(throws: ECMA.`424`.Error.unexpected("name")) { try ECMA.`424`.License(json: ["id": "MIT", "name": "MIT License"]) }
    }

    @Test
    func `an unknown acknowledgement is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("acknowledgement")) { try ECMA.`424`.License(json: ["id": "MIT", "acknowledgement": "assumed"]) }
    }

    @Test
    func `a url that is not text is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("url")) { try ECMA.`424`.License(json: ["id": "MIT", "url": 1]) }
    }
}
