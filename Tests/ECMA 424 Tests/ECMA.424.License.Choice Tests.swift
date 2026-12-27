import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.License.Choice Tests` {}

extension `ECMA.424.License.Choice Tests` {

    @Test
    func `a choice that is not an object is malformed`() {
        #expect(throws: ECMA.`424`.Error.malformed) { try ECMA.`424`.License.Choice(json: "MIT") }
    }

    @Test
    func `a license that is not an object is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("license")) { try ECMA.`424`.License.Choice(json: ["license": "MIT"]) }
    }

    @Test
    func `a choice without a license or an expression is refused`() {
        #expect(throws: ECMA.`424`.Error.missing("expression")) { try ECMA.`424`.License.Choice(json: ["acknowledgement": "declared"]) }
    }
}
