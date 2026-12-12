#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ECMA_424
    import Testing

    /// Each `json` builds the JSON object or array it returns: its members are one allocation, and a
    /// nested object or array is one more.
    extension Allocations {
        @Test
        func `ECMA.424.Attachment.json builds its object`() {
            let attachment = ECMA.`424`.Attachment(content: "a")
            Self.record("ECMA.`424`.Attachment.json", expected: 1) { Benchmark.consume(attachment.json) }
        }

        @Test
        func `ECMA.424.License.json builds its object`() {
            let license = ECMA.`424`.License(.spdx("MIT"))
            Self.record("ECMA.`424`.License.json", expected: 1) { Benchmark.consume(license.json) }
        }

        @Test
        func `ECMA.424.License.Choice.json builds its object and the license's`() {
            let choice = ECMA.`424`.License.Choice.license(ECMA.`424`.License(.spdx("MIT")))
            Self.record("ECMA.`424`.License.Choice.json", expected: 2) { Benchmark.consume(choice.json) }
        }

        @Test
        func `ECMA.424.Metadata.Lifecycle.json builds its object`() {
            let lifecycle = ECMA.`424`.Metadata.Lifecycle.phase(.design)
            Self.record("ECMA.`424`.Metadata.Lifecycle.json", expected: 1) { Benchmark.consume(lifecycle.json) }
        }

        @Test
        func `ECMA.424.Metadata.Tools.json builds its array`() {
            let tools = ECMA.`424`.Metadata.Tools.legacy([ECMA.`424`.Tool()])
            Self.record("ECMA.`424`.Metadata.Tools.json", expected: 1) { Benchmark.consume(tools.json) }
        }

        @Test
        func `ECMA.424.Property.json builds its object`() {
            let property = ECMA.`424`.Property(name: "a")
            Self.record("ECMA.`424`.Property.json", expected: 1) { Benchmark.consume(property.json) }
        }
    }
#endif
