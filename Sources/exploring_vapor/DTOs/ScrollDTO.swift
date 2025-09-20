import Fluent
import Vapor
import struct Foundation.UUID

struct ScrollDTO: Content {
    var id: UUID
    var rank: String
    var jutsu: String
    var usage: String
    
    func toModel() -> Scroll {
        let model = Scroll()
        
        model.id = self.id
        model.rank = self.rank
        model.jutsu = self.jutsu
        model.usage = self.usage
        
        return model
    }
}

struct ScrollCreateRequestDTO: Content {
    var id: UUID?
    var rank: String
    var jutsu: String
    var usage: String

    func toModel() -> Scroll {
        let model = Scroll()
        
        model.id = self.id ?? UUID()
        model.rank = self.rank
        model.jutsu = self.jutsu
        model.usage = self.usage
        
        return model
    }
    
}
