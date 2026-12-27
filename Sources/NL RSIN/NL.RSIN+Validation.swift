extension NL.RSIN {
    public init(_ text: some StringProtocol) throws(NL.RSIN.Error) {
        let bytes = text.utf8
        guard bytes.allSatisfy({ $0 >= UInt8(ascii: "0") && $0 <= UInt8(ascii: "9") }) else {
            throw .invalidCharacter
        }
        let count = bytes.count
        guard count == 9 else {
            throw .invalidLength(count)
        }
        let digits = bytes.lazy.map { $0 &- UInt8(ascii: "0") }
        guard digits.contains(where: { $0 != 0 }), NL.RSIN.Eleven.isSatisfied(by: digits) else {
            throw .invalidChecksum
        }
        self.value = String(text)
    }
}

extension NL.RSIN: CustomStringConvertible {
    public var description: String { value }
}
