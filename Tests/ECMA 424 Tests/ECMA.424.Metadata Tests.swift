import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.Metadata Tests` {}

extension `ECMA.424.Metadata Tests` {

    @Test
    func `every member is read and written`() throws {
        let json: IETF.RFC.`8259`.Value = [
            "timestamp": "2020-04-13T20:20:39Z",
            "lifecycles": [["phase": "build"], ["name": "review", "description": "By hand."]],
            "tools": ["components": [["type": "application", "name": "tool"]]],
            "manufacturer": ["name": "Manufacturer"],
            "authors": [["name": "Author"]],
            "component": ["type": "application", "name": "app"],
            "supplier": ["name": "Supplier"],
            "licenses": [["expression": "MIT"]],
            "properties": [["name": "origin", "value": "manifest"]],
        ]
        #expect(try ECMA.`424`.Metadata(json: json).json == json)
    }

    @Test
    func `metadata without members is an empty object`() {
        #expect(ECMA.`424`.Metadata().json == [:])
    }
}

extension `ECMA.424.Metadata Tests` {

    @Test
    func `a timestamp that is not text is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("timestamp")) { try ECMA.`424`.Metadata(json: ["timestamp": 2020]) }
    }
}
