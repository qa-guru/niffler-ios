//
//  AuthorizationTests 2.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

final class AuthorizationTests: BaseTest {

    func test_LoginWithValidCredentials() {
        loginPage
            .enterCredentials(login: "stage", password: "12345")
            .tapLoginButton()

        spendListPage.verifyAtLeastOneSpendIsVisible()
    }

    func test_LoginWithInvalidPassword() {
        loginPage
            .enterCredentials(login: "stage", password: "123456")
            .tapLoginButton()
            .verifyInvalidCredentialsError()
    }
}
