import Fluent
import Vapor

struct ScrollController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        let scrollRoute = routes.grouped("scroll")

        scrollRoute.get(use: self.index)
        scrollRoute.get(":id",use: self.byId(req:))
        scrollRoute.post(use: self.create)
        scrollRoute.patch(":id", use: self.update)
        scrollRoute.delete(":id", use: self.delete)

    }

    @Sendable
    func index(req: Request) async throws -> [ScrollDTO] {
        try await Scroll.query(on: req.db).all().map { $0.toDTO() }
    }

    @Sendable
    func byId(req: Request) async throws -> ScrollDTO {
        guard let scroll = try await Scroll.find(req.parameters.get("id"), on: req.db) else {
            throw Abort(.notFound)
        }

        return scroll.toDTO();
    }

    @Sendable
    func create(req: Request) async throws -> ScrollDTO {
        let scroll = try req.content.decode(ScrollCreateRequestDTO.self).toModel()

        try await scroll.save(on: req.db)
        return scroll.toDTO()
    }

    @Sendable
    func update(req: Request) async throws -> HTTPStatus {
        let scroll = try req.content.decode(ScrollCreateRequestDTO.self).toModel()

        try await Scroll.query(on: req.db)
        .set(\.$jutsu, to: scroll.jutsu)
        .set(\.$rank, to: scroll.rank)
        .set(\.$usage, to: scroll.usage)
        .filter(\.$id == scroll.id!)
        .update()

        return HTTPStatus.accepted
    }

    @Sendable
    func delete(req: Request) async throws -> HTTPStatus {
        guard let scroll = try await Scroll.find(req.parameters.get("id"), on: req.db) else {
            throw Abort(.notFound)
        }

        try await scroll.delete(on: req.db)
        return .noContent
    }
}
