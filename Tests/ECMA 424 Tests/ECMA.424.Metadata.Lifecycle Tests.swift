import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.Metadata.Lifecycle Tests` {}

extension `ECMA.424.Metadata.Lifecycle Tests` {

    @Test
    func `a lifecycle that is not an object is malformed`() {
        #expect(throws: ECMA.`424`.Error.malformed) { try ECMA.`424`.Metadata.Lifecycle(json: "build") }
    }

    @Test
    func `an unknown phase is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("phase")) { try ECMA.`424`.Metadata.Lifecycle(json: ["phase": "review"]) }
    }

    @Test
    func `a phase stands without a name`() {
        #expect(throws: ECMA.`424`.Error.unexpected("name")) { try ECMA.`424`.Metadata.Lifecycle(json: ["phase": "build", "name": "review"]) }
    }

    @Test
    func `a custom lifecycle has a name`() {
        #expect(throws: ECMA.`424`.Error.missing("name")) { try ECMA.`424`.Metadata.Lifecycle(json: ["description": "By hand."]) }
    }
}
