import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.Organization Tests` {}

extension `ECMA.424.Organization Tests` {

    @Test
    func `every member is read and written`() throws {
        let json: IETF.RFC.`8259`.Value = [
            "bom-ref": "a",
            "name": "Example",
            "url": ["https://example.com"],
            "contact": [["bom-ref": "b", "name": "Contact", "email": "contact@example.com", "phone": "800-555-1212"]],
        ]
        #expect(try ECMA.`424`.Organization(json: json).json == json)
    }

    @Test
    func `an organization without members is an empty object`() {
        #expect(ECMA.`424`.Organization().json == [:])
    }
}

extension `ECMA.424.Organization Tests` {

    @Test
    func `a url that is not text is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("url")) { try ECMA.`424`.Organization(json: ["url": [1]]) }
    }

    @Test
    func `an email address that does not parse is left out`() throws {
        let contact = try ECMA.`424`.Organization.Contact(json: ["name": "Contact", "email": "contact"])
        #expect(contact.json == ["name": "Contact"])
    }
}
