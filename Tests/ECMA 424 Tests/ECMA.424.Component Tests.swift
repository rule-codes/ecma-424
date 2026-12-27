import ECMA_424
import IETF_RFC_8259
import Testing

@Suite struct `ECMA.424.Component Tests` {}

extension `ECMA.424.Component Tests` {

    @Test
    func `every member is read and written`() throws {
        let json: IETF.RFC.`8259`.Value = [
            "type": "library",
            "mime-type": "text/plain",
            "bom-ref": "a",
            "supplier": ["name": "Supplier"],
            "manufacturer": ["name": "Manufacturer"],
            "authors": [["name": "Author"]],
            "publisher": "Publisher",
            "group": "org.example",
            "name": "library",
            "version": "1.0.0",
            "description": "A library.",
            "scope": "optional",
            "hashes": [["alg": "MD5", "content": "3942447fac867ae5cdb3229b658f4d48"]],
            "licenses": [["license": ["id": "MIT"]]],
            "copyright": "Example",
            "cpe": "cpe:2.3:a:example:library:1.0.0:*:*:*:*:*:*:*",
            "purl": "pkg:maven/com.example/library@1.0.0",
            "omniborId": ["gitoid:blob:sha1:a94a8fe5ccb19ba61c4c0873d391e987982fbbd3"],
            "swhid": ["swh:1:cnt:94a9ed024d3859793618152ea559a168bbcbb5e2"],
            "externalReferences": [["url": "https://example.com", "type": "website"]],
            "components": [["type": "file", "name": "inner"]],
            "properties": [["name": "origin", "value": "manifest"]],
            "tags": ["cryptography"],
        ]
        #expect(try ECMA.`424`.Component(json: json).json == json)
    }
}

extension `ECMA.424.Component Tests` {

    @Test
    func `a purl that is no package URL is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("purl")) { try ECMA.`424`.Component(json: ["type": "library", "name": "a", "purl": "maven/a"]) }
        #expect(throws: ECMA.`424`.Error.invalid("purl")) { try ECMA.`424`.Component(json: ["type": "library", "name": "a", "purl": 1]) }
    }

    @Test
    func `a name that is not text is refused`() {
        #expect(throws: ECMA.`424`.Error.invalid("name")) { try ECMA.`424`.Component(json: ["type": "library", "name": 1]) }
    }

    @Test
    func `tags are a list of distinct texts`() {
        #expect(throws: ECMA.`424`.Error.invalid("tags")) { try ECMA.`424`.Component(json: ["type": "library", "name": "a", "tags": "b"]) }
        #expect(throws: ECMA.`424`.Error.invalid("tags")) { try ECMA.`424`.Component(json: ["type": "library", "name": "a", "tags": [1]]) }
        #expect(throws: ECMA.`424`.Error.duplicate("tags")) { try ECMA.`424`.Component(json: ["type": "library", "name": "a", "tags": ["b", "b"]]) }
    }
}
