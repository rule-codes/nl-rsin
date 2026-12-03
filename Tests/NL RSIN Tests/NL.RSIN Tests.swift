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
}
