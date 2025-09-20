@testable import exploring_vapor
import VaporTesting
import Testing
import Fluent

extension ScrollDTO: Equatable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.id == rhs.id && lhs.rank == rhs.rank && lhs.jutsu == rhs.jutsu && lhs.usage == rhs.usage
    }
}

@Suite("App Tests with DB", .serialized)
struct exploring_vaporTests {
    private func withApp(_ test: (Application) async throws -> ()) async throws {
        let app = try await Application.make(.testing)
        do {
            try await configure(app)
            try await app.autoMigrate()
            try await test(app)
            try await app.autoRevert()
        } catch {
            try? await app.autoRevert()
            try await app.asyncShutdown()
            throw error
        }
        try await app.asyncShutdown()
    }
    
    // @Test("Test Hello World Route")
    // func helloWorld() async throws {
    //     try await withApp { app in
    //         try await app.testing().test(.GET, "hello", afterResponse: { res async in
    //             #expect(res.status == .ok)
    //             #expect(res.body.string == "Hello, world!")
    //         })
    //     }
    // }
    
    @Test("Getting all the Scrolls")
    func getAllScrolls() async throws {
        try await withApp { app in

            let sampleScrolls = [Scroll(id: UUID(), rank: "GENIN", jutsu: "1 thousand years of death", usage: "humiliate your opponent"), Scroll(id: UUID(), rank: "JONIN", jutsu: "Rasengan", usage: "All purpose physical attack, suited as 0HKO move")]

            try await sampleScrolls.create(on: app.db)
            
            try await app.testing().test(.GET, "scroll", afterResponse: { res async throws in
                #expect(res.status == .ok)
                #expect(try
                    res.content.decode([ScrollDTO].self).sorted(by: { ($0.jutsu) < ($1.jutsu) }) ==
                    sampleScrolls.map { $0.toDTO() }.sorted(by: { ($0.jutsu) < ($1.jutsu) })
                )
            })
        }
    }
    
    @Test("Creating a Scroll")
    func createScroll() async throws {
        let newDTO = ScrollDTO(id: UUID(), rank: "FORBIDDEN", jutsu: "Kage bushin no jutsu", usage: "creates sentient clones of the user. equally diving chakra amongst all clones")
        
        try await withApp { app in
            try await app.testing().test(.POST, "scroll", beforeRequest: { req in
                try req.content.encode(newDTO)
            }, afterResponse: { res async throws in
                #expect(res.status == .ok)
                let models = try await Scroll.query(on: app.db).all()
                #expect(models.map({ $0.toDTO().jutsu }) == [newDTO.jutsu])
            })
        }
    }
    
    @Test("Deleting a Scroll")
    func deleteScroll() async throws {
        let testScrolls = [Scroll(id: UUID(), rank: "KAGE", jutsu: "Summoning Jutsu: Reanimation", usage: "Summons the dead in exchange for a soul. Jutsu does not stop if user dies"), Scroll(id: UUID(), rank: "GENIN", jutsu: "shadow shuriken", usage: "3 steps attack to catch opponent off guard and create an opening")]
        
        try await withApp { app in
            try await testScrolls.create(on: app.db)
            
            try await app.testing().test(.DELETE, "scroll/\(testScrolls[0].requireID())", afterResponse: { res async throws in
                #expect(res.status == .noContent)
                let model = try await Scroll.find(testScrolls[0].id, on: app.db)
                #expect(model == nil)
            })
        }
    }
}
