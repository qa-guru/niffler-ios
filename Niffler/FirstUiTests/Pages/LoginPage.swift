//
//  LoginPage.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class LoginPage: BasePage {
    // MARK: Input

    @discardableResult
    func enterCredentials(login: String, password: String) -> Self {
        XCTContext.runActivity(named: "Ввод логина «\(login)» и пароля «\(password)» для входа") { _ in
            app.textFields["userNameTextField"].tap()
            app.textFields["userNameTextField"].typeText(login)

            app.secureTextFields["passwordTextField"].tap()
            app.secureTextFields["passwordTextField"].typeText(password + "\n")
        }
        return self
    }

    // MARK: Actions

    @discardableResult
    func tapLoginButton() -> Self {
        XCTContext.runActivity(named: "Нажатие на кнопку входа") { _ in
            app.buttons["loginButton"].tap()
        }
        return self
    }

    @discardableResult
    func tapCreateNewAccountLink() -> Self {
        XCTContext.runActivity(named: "Нажатие на ссылку «Create new account»") { _ in
            app.staticTexts["Create new account"].tap()
        }
        return self
    }

    // MARK: Assertions

    @discardableResult
    func verifyInvalidCredentialsError(file: StaticString = #filePath, line: UInt = #line) -> Self {
        XCTContext.runActivity(named: "Проверка сообщения об ошибке входа") { _ in
            XCTAssertTrue(
                app.staticTexts["Нет такого пользователя. Попробуйте другие данные"].waitForExistence(timeout: 4),
                "За 4 секунды не появилось сообщение «Нет такого пользователя. Попробуйте другие данные».",
                file: file, line: line
            )
        }
        return self
    }
}
