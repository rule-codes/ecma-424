#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import ECMA_424
    import IETF_RFC_3987
    import ISO_5962_License_Expression
    import Testing

    /// Hand counts of the declarations the tool has no value for: each `init(json:)` reads the JSON that
    /// the same type's `json` wrote, and the rest are called on the smallest value of their type. Reading
    /// an object allocates nothing; each `json` that builds an object allocates its members, and
    /// `Metadata.Tools` its array of tools. `Hash` converts its content between bytes and hex
    /// text. `License.Expression` parses its SPDX expression.
    extension Allocations {
        static func decoding<Value>(_ call: String, expected: UInt, _ decode: () throws(ECMA.`424`.Error) -> Value) {
            Self.record(call, expected: expected) {
                do throws(ECMA.`424`.Error) {
                    Benchmark.consume(try decode())
                } catch {
                    Benchmark.consume(error)
                }
            }
        }

        @Test
        func `ECMA.424 enumerations read their JSON string`() {
            let encoding = ECMA.`424`.Attachment.Encoding.base64.json
            let kind = ECMA.`424`.Component.Kind.library.json
            let scope = ECMA.`424`.Component.Scope.required.json
            let algorithm = ECMA.`424`.Hash.Algorithm.sha256.json
            let acknowledgement = ECMA.`424`.License.Acknowledgement.declared.json
            let phase = ECMA.`424`.Metadata.Lifecycle.Phase.design.json
            let external = ECMA.`424`.Reference.External.Kind.vcs.json
            Self.decoding("ECMA.`424`.Attachment.Encoding.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Attachment.Encoding(json: encoding)
            }
            Self.decoding("ECMA.`424`.Component.Kind.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Component.Kind(json: kind)
            }
            Self.decoding("ECMA.`424`.Component.Scope.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Component.Scope(json: scope)
            }
            Self.decoding("ECMA.`424`.Hash.Algorithm.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Hash.Algorithm(json: algorithm)
            }
            Self.decoding("ECMA.`424`.License.Acknowledgement.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.License.Acknowledgement(json: acknowledgement)
            }
            Self.decoding("ECMA.`424`.Metadata.Lifecycle.Phase.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Metadata.Lifecycle.Phase(json: phase)
            }
            Self.decoding("ECMA.`424`.Reference.External.Kind.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Reference.External.Kind(json: external)
            }
        }

        @Test
        func `ECMA.424.BOM.Version reads its JSON number`() {
            let version = ECMA.`424`.BOM.Version.first.json
            Self.decoding("ECMA.`424`.BOM.Version.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.BOM.Version(json: version)
            }
        }

        @Test
        func `ECMA.424.Reference is read, written and described`() throws {
            let reference = try ECMA.`424`.Reference("a")
            let json = reference.json
            Self.record("ECMA.`424`.Reference.json", expected: 0) { Benchmark.consume(reference.json) }
            Self.record("ECMA.`424`.Reference.description", expected: 0) { Benchmark.consume(reference.description) }
            Self.decoding("ECMA.`424`.Reference.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Reference(json: json)
            }
        }

        @Test
        func `ECMA.424.Dependency is built, read and written`() throws {
            let reference = try ECMA.`424`.Reference("a")
            let dependency = try ECMA.`424`.Dependency(ref: reference)
            let json = dependency.json
            Self.decoding("ECMA.`424`.Dependency.init(ref:dependsOn:provides:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Dependency(ref: reference)
            }
            Self.record("ECMA.`424`.Dependency.json", expected: 1) { Benchmark.consume(dependency.json) }
            Self.decoding("ECMA.`424`.Dependency.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Dependency(json: json)
            }
        }

        @Test
        func `ECMA.424.Hash is read and written`() throws {
            let hash = try ECMA.`424`.Hash(algorithm: .sha256, content: [Byte](repeating: Byte(bitPattern: 0xAB), count: 32))
            let json = hash.json
            Self.record("ECMA.`424`.Hash.json", expected: 4) { Benchmark.consume(hash.json) }
            Self.decoding("ECMA.`424`.Hash.init(json:)", expected: 4) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Hash(json: json)
            }
        }

        @Test
        func `ECMA.424.Reference.External is built, read and written`() throws {
            let url = try IETF.RFC.`3987`.IRI.Reference("https://a")
            let external = ECMA.`424`.Reference.External(url: url, kind: .vcs)
            let json = external.json
            Self.record("ECMA.`424`.Reference.External.init(url:kind:comment:hashes:properties:)", expected: 0) {
                Benchmark.consume(ECMA.`424`.Reference.External(url: url, kind: .vcs))
            }
            Self.record("ECMA.`424`.Reference.External.json", expected: 1) { Benchmark.consume(external.json) }
            Self.decoding("ECMA.`424`.Reference.External.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Reference.External(json: json)
            }
        }

        @Test
        func `ECMA.424.License.Expression is built, read and written`() {
            let value = ISO.`5962`.Expression.simple(.license("MIT"))
            let expression = ECMA.`424`.License.Expression(value)
            let json = expression.json
            Self.record("ECMA.`424`.License.Expression.init(_:reference:acknowledgement:properties:)", expected: 0) {
                Benchmark.consume(ECMA.`424`.License.Expression(value))
            }
            Self.record("ECMA.`424`.License.Expression.json", expected: 1) { Benchmark.consume(expression.json) }
            Self.decoding("ECMA.`424`.License.Expression.init(json:)", expected: 2) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.License.Expression(json: json)
            }
        }

        @Test
        func `ECMA.424 objects read their JSON object`() throws {
            let attachment = ECMA.`424`.Attachment(content: "a").json
            let license = ECMA.`424`.License(.spdx("MIT")).json
            let choice = ECMA.`424`.License.Choice.license(ECMA.`424`.License(.spdx("MIT"))).json
            let lifecycle = ECMA.`424`.Metadata.Lifecycle.phase(.design).json
            let tools = ECMA.`424`.Metadata.Tools.legacy([ECMA.`424`.Tool(name: "a")]).json
            let metadata = ECMA.`424`.Metadata().json
            let contact = ECMA.`424`.Organization.Contact(name: "a").json
            let organization = ECMA.`424`.Organization(name: "a").json
            let property = ECMA.`424`.Property(name: "a").json
            let tool = ECMA.`424`.Tool(name: "a").json
            Self.decoding("ECMA.`424`.Attachment.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Attachment(json: attachment)
            }
            Self.decoding("ECMA.`424`.License.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.License(json: license)
            }
            Self.decoding("ECMA.`424`.License.Choice.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.License.Choice(json: choice)
            }
            Self.decoding("ECMA.`424`.Metadata.Lifecycle.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Metadata.Lifecycle(json: lifecycle)
            }
            Self.decoding("ECMA.`424`.Metadata.Tools.init(json:)", expected: 1) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Metadata.Tools(json: tools)
            }
            Self.decoding("ECMA.`424`.Metadata.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Metadata(json: metadata)
            }
            Self.decoding("ECMA.`424`.Organization.Contact.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Organization.Contact(json: contact)
            }
            Self.decoding("ECMA.`424`.Organization.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Organization(json: organization)
            }
            Self.decoding("ECMA.`424`.Property.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Property(json: property)
            }
            Self.decoding("ECMA.`424`.Tool.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Tool(json: tool)
            }
        }

        @Test
        func `ECMA.424.Component and BOM are read and written`() throws {
            let component = try ECMA.`424`.Component(kind: .library, name: "a")
            let bom = try ECMA.`424`.BOM()
            let componentJSON = component.json
            let bomJSON = bom.json
            Self.record("ECMA.`424`.Component.json", expected: 1) { Benchmark.consume(component.json) }
            Self.record("ECMA.`424`.BOM.json", expected: 1) { Benchmark.consume(bom.json) }
            Self.decoding("ECMA.`424`.Component.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.Component(json: componentJSON)
            }
            Self.decoding("ECMA.`424`.BOM.init(json:)", expected: 0) {
                () throws(ECMA.`424`.Error) in try ECMA.`424`.BOM(json: bomJSON)
            }
        }
    }
#endif
