import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.License.Expression Tests` {}

extension `ECMA.424.License.Expression Tests` {

    @Test
    func `every member is read and written`() throws {
        let json: IETF.RFC.`8259`.Value = ["expression": "MIT", "acknowledgement": "concluded", "bom-ref": "a", "properties": [["name": "origin", "value": "manifest"]]]
        #expect(try ECMA.`424`.License.Expression(json: json).json == json)
    }
}

extension `ECMA.424.License.Expression Tests` {

    @Test
    func `an expression that is not text is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("expression")) { try ECMA.`424`.License.Expression(json: ["expression": 1]) }
    }
}
