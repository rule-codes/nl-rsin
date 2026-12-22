import NL_RSIN
import Testing

enum `NL.RSIN Tests` {}

extension `NL.RSIN Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `NL.RSIN Tests`.Test.Unit {

    @Test(arguments: ["111222333", "123456782"])
    func `numbers that pass the eleven test are accepted`(text: String) throws {
        #expect(try NL.RSIN(text).value == text)
    }

    @Test
    func `numbers that fail the eleven test are refused`() {
        #expect(throws: NL.RSIN.Error.invalidChecksum) {
            try NL.RSIN("123456789")
        }
    }

    @Test(arguments: ["111222333", "010000021"])
    func `the description is the number itself, which reads back`(text: String) throws {
        let value = try NL.RSIN(text)
        #expect(String(describing: value) == text)
        #expect(try NL.RSIN(String(describing: value)) == value)
    }
}

extension `NL.RSIN Tests`.Test.`Edge Case` {

    @Test
    func `the wrong number of digits is refused`() {
        #expect(throws: NL.RSIN.Error.invalidLength(0)) {
            try NL.RSIN("")
        }
        #expect(throws: NL.RSIN.Error.invalidLength(8)) {
            try NL.RSIN("11222333")
        }
        #expect(throws: NL.RSIN.Error.invalidCharacter) {
            try NL.RSIN("111 222 333")
        }
    }

    @Test
    func `nine zeros, the placeholder forms print, are refused`() {
        #expect(throws: NL.RSIN.Error.invalidChecksum) {
            try NL.RSIN("000000000")
        }
    }

    @Test
    func `text is never cleaned up`() throws {
        #expect(throws: NL.RSIN.Error.invalidCharacter) {
            try NL.RSIN("1112.22.333")
        }
        #expect(throws: NL.RSIN.Error.invalidCharacter) {
            try NL.RSIN("NL111222333")
        }
        #expect(throws: NL.RSIN.Error.invalidLength(8)) {
            try NL.RSIN("10000021")
        }
        #expect(try NL.RSIN("010000021").value == "010000021")
    }

    @Test
    func `non-ASCII digits are refused`() {
        #expect(throws: NL.RSIN.Error.invalidCharacter) {
            try NL.RSIN("11122233١")
        }
    }

    @Test
    func `characters are checked before length`() {
        #expect(throws: NL.RSIN.Error.invalidCharacter) {
            try NL.RSIN("1112 22333")
        }
        #expect(throws: NL.RSIN.Error.invalidCharacter) {
            try NL.RSIN("1.2")
        }
    }
}
