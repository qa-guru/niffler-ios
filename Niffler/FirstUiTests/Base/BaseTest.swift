//
//  Untitled.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class BaseTest: XCTestCase {
    
    var app: XCUIApplication!
    
    lazy var loginPage = LoginPage(app: app)
    lazy var registrationPage = RegistrationPage(app: app)
    lazy var spendListPage = SpendListPage(app: app)
    lazy var addSpendPage = AddSpendPage(app: app)
    lazy var categorySelectionPage = CategorySelectionPage(app: app)
    lazy var congratulationsAlert = CongratulationsAlert(app: app)
    lazy var profilePage = ProfilePage(app: app)

    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        launchAppWithoutLogin()
    }
    
    override func tearDown() {
        app?.terminate()
        app = nil
        super.tearDown()
    }
    
    // MARK: - App Launch

    func launchAppWithoutLogin() {
        XCTContext.runActivity(named: "Запуск приложения без авторизации") { _ in
            app = XCUIApplication()
            app.launchArguments = ["RemoveAuthOnStart"]
            app.launch()
        }
    }
}
