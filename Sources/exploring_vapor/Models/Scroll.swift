import Fluent
import struct Foundation.UUID

/// Property wrappers interact poorly with `Sendable` checking, causing a warning for the `@ID` property
/// It is recommended you write your model with sendability checking on and then suppress the warning
/// afterwards with `@unchecked Sendable`.

final class Scroll: Model, @unchecked Sendable {
    static let schema = "scroll"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "rank")
    var rank: String

    @Field(key: "jutsu")
    var jutsu: String

    @Field(key: "usage")
    var usage: String

    init() { }

    init(id: UUID? = nil, rank: String, jutsu: String, usage: String) {
        self.id = id ?? UUID()
        self.rank = rank
        self.jutsu = jutsu
        self.usage = usage
    }

    func toDTO() -> ScrollDTO {
        .init(
            id: self.id!,
            rank: self.rank,
            jutsu: self.jutsu,
            usage: self.usage
        )
    }
}
