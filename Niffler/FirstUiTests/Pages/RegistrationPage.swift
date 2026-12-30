//
//  RegistrationPage.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class RegistrationPage: BasePage {
    // MARK: Input

    @discardableResult
    func fillRegistrationForm(login: String, password: String) -> Self {
        XCTContext.runActivity(named: "Ввод логина «\(login)» и пароля «\(password)» с подтверждением при регистрации") { _ in
            app.textFields.matching(identifier: "userNameTextField").element(boundBy: 0).tap()
            app.textFields.matching(identifier: "userNameTextField").element(boundBy: 0).typeText(login)

            app.secureTextFields.matching(identifier: "passwordTextField").element(boundBy: 0).tap()
            app.secureTextFields.matching(identifier: "passwordTextField").element(boundBy: 0).typeText(password)

            app.secureTextFields["confirmPasswordTextField"].tap()
            app.secureTextFields["confirmPasswordTextField"].typeText(password + "\n")
        }
        return self
    }

    // MARK: Actions

    @discardableResult
    func togglePasswordVisibility() -> Self {
        XCTContext.runActivity(named: "Переключение видимости пароля") { _ in
            app.buttons.matching(identifier: "passwordTextField").element(boundBy: 1).tap()
        }
        return self
    }

    @discardableResult
    func tapSignUpButton() -> Self {
        XCTContext.runActivity(named: "Нажатие на кнопку «Sign Up»") { _ in
            app.buttons["Sign Up"].tap()
        }
        return self
    }

    // MARK: Assertions

    @discardableResult
    func verifyRegistrationScreenAppeared(file: StaticString = #filePath, line: UInt = #line) -> Self {
        XCTContext.runActivity(named: "Проверка появления экрана регистрации") { _ in
            XCTAssertTrue(
                app.staticTexts["Sign Up"].waitForExistence(timeout: 4),
                "За 4 секунды не появился заголовок «Sign Up» на экране регистрации.",
                file: file, line: line
            )
        }
        return self
    }

    @discardableResult
    func verifyLoginTransferred(_ login: String, file: StaticString = #filePath, line: UInt = #line) -> Self {
        XCTContext.runActivity(named: "Проверка переноса логина «\(login)» в форму регистрации") { _ in
            XCTAssertEqual(
                app.textFields.matching(identifier: "userNameTextField").element(boundBy: 0).value as? String, login,
                "Логин в форме регистрации не совпадает с логином, введённым при входе.",
                file: file, line: line
            )
        }
        return self
    }

    @discardableResult
    func verifyPasswordTransferred(_ password: String, file: StaticString = #filePath, line: UInt = #line) -> Self {
        XCTContext.runActivity(named: "Проверка переноса пароля «\(password)» в форму регистрации") { _ in
            XCTAssertEqual(
                app.textFields["passwordTextField"].value as? String, password,
                "Пароль в форме регистрации не совпадает с паролем, введённым при входе.",
                file: file, line: line
            )
        }
        return self
    }
}
