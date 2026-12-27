import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.Hash Tests` {}

extension `ECMA.424.Hash Tests` {

    @Test
    func `the algorithm and the content are required`() {
        #expect(throws: ECMA.`424`.Error.missing("alg")) { try ECMA.`424`.Hash(json: ["content": "3942447fac867ae5cdb3229b658f4d48"]) }
        #expect(throws: ECMA.`424`.Error.missing("content")) { try ECMA.`424`.Hash(json: ["alg": "MD5"]) }
    }

    @Test
    func `content of a length no algorithm gives is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("content")) { try ECMA.`424`.Hash(algorithm: .md5, content: []) }
        #expect(throws: ECMA.`424`.Error.invalid("content")) { try ECMA.`424`.Hash(json: ["alg": "MD5", "content": "39"]) }
    }
}
