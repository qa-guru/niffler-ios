//
//  LoginPage.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class LoginPage: BasePage {
    // MARK: Input

    func enterCredentials(login: String, password: String) {
        XCTContext.runActivity(named: "Ввод логина «\(login)» и пароля «\(password)» для входа") { _ in
            app.textFields["userNameTextField"].tap()
            app.textFields["userNameTextField"].typeText(login)

            app.secureTextFields["passwordTextField"].tap()
            app.secureTextFields["passwordTextField"].typeText(password + "\n")
        }
    }

    // MARK: Actions

    func tapLoginButton() {
        XCTContext.runActivity(named: "Нажатие на кнопку входа") { _ in
            app.buttons["loginButton"].tap()
        }
    }

    func tapCreateNewAccountLink() {
        XCTContext.runActivity(named: "Нажатие на ссылку «Create new account»") { _ in
            app.staticTexts["Create new account"].tap()
        }
    }

    // MARK: Assertions

    func verifyInvalidCredentialsError(file: StaticString = #filePath, line: UInt = #line) {
        XCTContext.runActivity(named: "Проверка сообщения об ошибке входа") { _ in
            XCTAssertTrue(
                app.staticTexts["Нет такого пользователя. Попробуйте другие данные"].waitForExistence(timeout: 4),
                "За 4 секунды не появилось сообщение «Нет такого пользователя. Попробуйте другие данные».",
                file: file, line: line
            )
        }
    }
}
