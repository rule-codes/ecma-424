import Binary
import Byte
import IETF_RFC_3987
import IETF_RFC_6531
import IETF_RFC_8259
import IETF_RFC_9110

extension ECMA.`424` {
    struct Members {
        let object: IETF.RFC.`8259`.Object

        init(_ json: IETF.RFC.`8259`.Value, known: Swift::Set<Swift::String>) throws(ECMA.`424`.Error) {
            guard let object = json.object else { throw .malformed }
            if let unknown = object.first(where: { !known.contains($0.key) }) {
                throw .unexpected(unknown.key)
            }
            self.object = object
        }
    }
}

extension ECMA.`424`.Members {
    func string(_ key: String) throws(ECMA.`424`.Error) -> String? {
        guard let member = object[key] else { return nil }
        guard let text = member.string else { throw .invalid(key) }
        return text
    }

    func iri(_ key: String) throws(ECMA.`424`.Error) -> IETF.RFC.`3987`.IRI.Reference? {
        try value(key, Self.iri)
    }

    func mediaType(_ key: String) throws(ECMA.`424`.Error) -> IETF.RFC.`9110`.MediaType? {
        guard let text = try string(key) else { return nil }
        do {
            return try IETF.RFC.`9110`.MediaType(text)
        } catch {
            return nil
        }
    }

    func email(_ key: String) throws(ECMA.`424`.Error) -> IETF.RFC.`6531`.Mailbox? {
        guard let text = try string(key) else { return nil }
        do throws(IETF.RFC.`6531`.Mailbox.Error) {
            return try IETF.RFC.`6531`.Mailbox(text)
        } catch {
            return nil
        }
    }

    func value<Value>(
        _ key: String,
        _ decode: (IETF.RFC.`8259`.Value) throws(ECMA.`424`.Error) -> Value
    ) throws(ECMA.`424`.Error) -> Value? {
        guard let member = object[key] else { return nil }
        return try Self.within(key, member, decode)
    }

    func values<Value>(
        _ key: String,
        _ decode: (IETF.RFC.`8259`.Value) throws(ECMA.`424`.Error) -> Value
    ) throws(ECMA.`424`.Error) -> [Value] {
        guard let member = object[key] else { return [] }
        guard let array = member.array else { throw .invalid(key) }
        return try array.map { element throws(ECMA.`424`.Error) in
            try Self.within(key, element, decode)
        }
    }

    func unique<Value: Hashable>(
        _ key: String,
        _ decode: (IETF.RFC.`8259`.Value) throws(ECMA.`424`.Error) -> Value
    ) throws(ECMA.`424`.Error) -> [Value] {
        let elements = try values(key, decode)
        return try Self.distinct(elements, key)
    }

    func strings(_ key: String) throws(ECMA.`424`.Error) -> [String] {
        try values(key) { element throws(ECMA.`424`.Error) in try Self.text(element, key) }
    }
}

extension ECMA.`424`.Members {
    static func within<Value>(
        _ key: String,
        _ json: IETF.RFC.`8259`.Value,
        _ decode: (IETF.RFC.`8259`.Value) throws(ECMA.`424`.Error) -> Value
    ) throws(ECMA.`424`.Error) -> Value {
        do throws(ECMA.`424`.Error) {
            return try decode(json)
        } catch {
            throw error == .malformed ? .invalid(key) : error
        }
    }

    static func text(_ json: IETF.RFC.`8259`.Value, _ key: String) throws(ECMA.`424`.Error) -> String {
        guard let text = json.string else { throw .invalid(key) }
        return text
    }

    static func iri(_ json: IETF.RFC.`8259`.Value) throws(ECMA.`424`.Error) -> IETF.RFC.`3987`.IRI.Reference {
        guard let text = json.string else { throw .malformed }
        do throws(IETF.RFC.`3987`.IRI.Error) {
            return try IETF.RFC.`3987`.IRI.Reference(text)
        } catch {
            throw .malformed
        }
    }

    static func distinct<Value: Hashable>(
        _ elements: [Value],
        _ key: String
    ) throws(ECMA.`424`.Error) -> [Value] {
        guard Swift::Set(elements).count == elements.count else { throw .duplicate(key) }
        return elements
    }
}

extension ECMA.`424`.Members {
    static let alphabet: [Byte] = "0123456789abcdef".utf8.map(Byte.init(bitPattern:))

    static func bytes(_ text: String, _ key: String) throws(ECMA.`424`.Error) -> [Byte] {
        guard let bytes = Binary.Base.`16`.decode(text.lowercased(), alphabet: alphabet) else {
            throw .invalid(key)
        }
        return bytes
    }

    static func hex(_ bytes: [Byte]) -> String {
        Binary.Base.`16`.encode(bytes, alphabet: alphabet)
    }
}

extension ECMA.`424`.Members {
    static func object<let size: Int>(
        _ members: InlineArray<size, (key: String, value: IETF.RFC.`8259`.Value?)>
    ) -> IETF.RFC.`8259`.Value {
        var count = 0
        for index in members.indices where members[index].value != nil { count += 1 }
        guard count > 0 else { return .object(IETF.RFC.`8259`.Object()) }
        var kept: [(key: String, value: IETF.RFC.`8259`.Value)] = []
        kept.reserveCapacity(count)
        for index in members.indices {
            if let value = members[index].value { kept.append((key: members[index].key, value: value)) }
        }
        return .object(IETF.RFC.`8259`.Object(kept))
    }

    static func text(_ value: String?) -> IETF.RFC.`8259`.Value? {
        value.map { IETF.RFC.`8259`.Value.string($0) }
    }

    static func array(_ elements: [IETF.RFC.`8259`.Value]) -> IETF.RFC.`8259`.Value? {
        elements.isEmpty ? nil : .array(IETF.RFC.`8259`.Array(elements))
    }

    static func strings(_ elements: [String]) -> IETF.RFC.`8259`.Value? {
        array(elements.map { IETF.RFC.`8259`.Value.string($0) })
    }
}
