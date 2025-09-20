//
//  File.swift
//  HelloVapor
//
//  Created by Akhil Gubbala on 16/06/25.
//

import Foundation
import Vapor

struct LogMiddleware: AsyncMiddleware{
    
    
    func respond(to request:Request, chainingTo next:any AsyncResponder) async throws -> Response {
        print("Log MiddleWare")
        return try await next.respond(to: request)
    }
}
