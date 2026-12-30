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
        registrationPage.verifyRegistrationScreenAppeared()
        registrationPage.fillRegistrationForm(
            login: "vanya\(Int.random(in: 100000...999999))",
            password: "12345"
        )
        registrationPage.tapSignUpButton()
        congratulationsAlert.verifyCongratulationsModal()
    }

    func test_LoginAndPasswordTransferToRegistration() {
        loginPage.enterCredentials(login: "stage", password: "12345")
        loginPage.tapCreateNewAccountLink()
        registrationPage.verifyRegistrationScreenAppeared()
        registrationPage.verifyLoginTransferred("stage")
        registrationPage.togglePasswordVisibility()
        registrationPage.verifyPasswordTransferred("12345")
    }
}
