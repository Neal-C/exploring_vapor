import Fluent

struct CreateScroll: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema("scroll")
            .id()
            .field("rank", .string, .required)
            .field("jutsu", .string, .required)
            .field("usage", .string, .required)
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema("scroll").delete()
    }
}
