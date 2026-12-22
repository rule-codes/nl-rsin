extension NL.RSIN {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalidLength(Int)
        case invalidCharacter
        case invalidChecksum
    }
}

extension NL.RSIN.Error: Swift.Hashable {}
