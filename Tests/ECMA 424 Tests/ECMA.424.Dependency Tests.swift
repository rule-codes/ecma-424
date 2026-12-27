import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.Dependency Tests` {}

extension `ECMA.424.Dependency Tests` {

    @Test
    func `every member is read and written`() throws {
        let json: IETF.RFC.`8259`.Value = ["ref": "a", "dependsOn": ["b", "c"], "provides": ["d"]]
        #expect(try ECMA.`424`.Dependency(json: json).json == json)
    }
}

extension `ECMA.424.Dependency Tests` {

    @Test
    func `provided references are distinct`() {
        #expect(throws: ECMA.`424`.Error.duplicate("provides")) { try ECMA.`424`.Dependency(json: ["ref": "a", "provides": ["b", "b"]]) }
    }
}
