import Vapor

func routes(_ app: Application) throws {
    app.post("movies") { req async throws in
        let movie = try req.content.decode(Movie.self)
        try await movie.save(on: req.db)
        return movie
    }
    app.get("movies", ":id") { req async throws in
        guard let movie = try await Movie.find(req.parameters.get("id"), on: req.db) else {
            throw Abort(.notFound, reason: "Movie with this ID not found")
        }
        return movie
    }
    app.get("movies") { req async throws in
            try await Movie.query(on: req.db).all()
        }
    app.delete("movies", ":id") { req async throws in
        guard let uuid = UUID(uuidString: req.parameters.get("id") ?? "") else {
            throw Abort(.badRequest, reason: "Invalid UUID")
        }

        guard let movie = try await Movie.find(uuid, on: req.db) else {
            throw Abort(.notFound, reason: "Movie not found")
        }

        try await movie.delete(on: req.db)
        return ["message": "Movie deleted"]
    }

}

