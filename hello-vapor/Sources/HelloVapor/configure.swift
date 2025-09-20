import Fluent
import FluentPostgresDriver
import Vapor

public func configure(_ app: Application) async throws {
    let dbConfig = SQLPostgresConfiguration(
        hostname: "localhost",
        port: 5432,
        username: "postgres",
        password: "password",
        database: "vapor_dev",
        tls: .disable
        
    )

    app.databases.use(.postgres(
        configuration: dbConfig,
        encodingContext: .default,
        decodingContext: .default
    ), as: .psql)
    app.migrations.add(CreateMovie()) 

    try routes(app)
}

