internal import Finite

extension NL.RSIN {
    public init(_ text: some StringProtocol) throws(NL.RSIN.Error) {
        let bytes = text.utf8
        let digits = bytes.lazy.compactMap { Finite.Ordinal<10>(exactly: Int($0) - Int(UInt8(ascii: "0"))) }
        let count = bytes.count
        guard digits.count == count else {
            throw .invalidCharacter
        }
        guard count == 9 else {
            throw .invalidLength(count)
        }
        guard digits.contains(where: { $0.underlying != .zero }), NL.RSIN.Eleven.isSatisfied(by: digits) else {
            throw .invalidChecksum
        }
        self.value = String(text)
    }
}

extension NL.RSIN: CustomStringConvertible {
    public var description: String { value }
}
