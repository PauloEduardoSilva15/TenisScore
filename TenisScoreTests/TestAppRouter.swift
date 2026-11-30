//
//  TestAppRouter.swift
//  TenisScoreTests
//
//  Created by Igor Carrasco on 24/11/26.
//

import Testing
import SwiftUI
@testable import TenisScore

@MainActor
struct TestAppRouter {
    
    @Test("Router starts with empty navigation state")
    func testRouterInitialState() {
        let router = AppRouter()

        #expect(router.path.count == 0)
        #expect(router.currentSheet == nil)
    }

    @Test("Push adds the requested route once", arguments: [Route.homeScreen, .newMatchView, .endMatchView])
    func testPushNewRouteToPath(route: Route) {
        let router = AppRouter()
        #expect(router.path.count == 0)
        router.push(route)
        #expect(router.path == [route])
        router.push(route)
        #expect(router.path == [route])
    }
    
    @Test("Pop removes only the last route and handles an empty path", arguments: [0, 1, 3])
    func testPopLastRoute(routeCount: Int) {
        let router = AppRouter()
        let routes: [Route] = [.endMatchView, .homeScreen, .newMatchView]
        for route in routes.prefix(routeCount) {
            router.push(route)
        }
        router.pop()
        #expect(router.path == Array(routes.prefix(max(0, routeCount - 1))))
    }

    @Test("Clean path routes", arguments: [0, 1, 4])
    func testPopAll(routeCount: Int) throws {
        
        let match = try Match(
            players: [Player(name: "Nome 1"), Player(name: "Nome 2")],
            playerQuantity: .singles,
            setQuantity: .three
        )
        
        let router = AppRouter()
        let routes: [Route] = [.homeScreen, .endMatchView, .newMatchView, .onMatchView(match: match)]
        for route in routes.prefix(routeCount) {
            router.push(route)
        }
        
        router.popAll()
        
        #expect(router.path.count == 0)
    }
    
    @Test("Show sheet", arguments: [Route.homeScreen, .newMatchView, .endMatchView])
    func testShowSheet(route: Route) {
        let router = AppRouter()
        router.showSheet(route)
        #expect(router.currentSheet == route)
    }
    
    @Test("Close sheet is safe with or without a presented sheet", arguments: [false, true])
    func testCloseSheet(presentSheet: Bool) {
        let router = AppRouter()
        if presentSheet { router.showSheet(.newMatchView) }
        
        router.closeSheet()
        #expect(router.currentSheet == nil)
    }

}
