import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.Attachment Tests` {}

extension `ECMA.424.Attachment Tests` {

    @Test
    func `every member is read and written`() throws {
        let json: IETF.RFC.`8259`.Value = ["contentType": "text/plain", "encoding": "base64", "content": "YQ=="]
        #expect(try ECMA.`424`.Attachment(json: json).json == json)
    }
}

extension `ECMA.424.Attachment Tests` {

    @Test
    func `the content is required`() {
        #expect(throws: ECMA.`424`.Error.missing("content")) { try ECMA.`424`.Attachment(json: ["encoding": "base64"]) }
    }

    @Test
    func `an encoding other than base64 is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("encoding")) { try ECMA.`424`.Attachment(json: ["encoding": "base32", "content": "a"]) }
        #expect(throws: ECMA.`424`.Error.invalid("encoding")) { try ECMA.`424`.Attachment(json: ["encoding": 64, "content": "a"]) }
    }

    @Test
    func `content that is not text is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("content")) { try ECMA.`424`.Attachment(json: ["content": 1]) }
    }

    @Test
    func `a content type that is not a media type is left out`() throws {
        let attachment = try ECMA.`424`.Attachment(json: ["contentType": "text", "content": "a"])
        #expect(attachment.json == ["content": "a"])
    }
}
