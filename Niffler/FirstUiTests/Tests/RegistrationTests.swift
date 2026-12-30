//
//  FirstUiTests.swift
//  FirstUiTests
//
//  Created by Иван Сафронов on 18.12.2026.
//

import XCTest

final class RegistrationTests: BaseTest {

    // MARK: - Registration Tests

    func test_CreateNewAccount() {
        loginPage.tapCreateNewAccountLink()

        registrationPage
            .verifyRegistrationScreenAppeared()
            .fillRegistrationForm(
                login: "vanya\(Int.random(in: 100000...999999))",
                password: "12345"
            )
            .tapSignUpButton()

        congratulationsAlert.verifyCongratulationsModal()
    }

    func test_LoginAndPasswordTransferToRegistration() {
        loginPage
            .enterCredentials(login: "stage", password: "12345")
            .tapCreateNewAccountLink()

        registrationPage
            .verifyRegistrationScreenAppeared()
            .verifyLoginTransferred("stage")
            .togglePasswordVisibility()
            .verifyPasswordTransferred("12345")
    }
}
