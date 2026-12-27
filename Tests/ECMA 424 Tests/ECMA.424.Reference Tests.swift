import ECMA_424
import Testing

@Suite struct `ECMA.424.Reference Tests` {}

extension `ECMA.424.Reference Tests` {

    @Test
    func `an empty reference is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("bom-ref")) { try ECMA.`424`.Reference("") }
    }
}
