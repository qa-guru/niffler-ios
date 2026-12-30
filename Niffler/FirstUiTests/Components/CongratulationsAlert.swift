//
//  CongratulationsAlert.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class CongratulationsAlert: BasePage {
    // MARK: Actions

    func tapLoginButtonInCongratulationsModal(file: StaticString = #filePath, line: UInt = #line) {
        let loginButton = app.alerts["Congratulations!"].buttons["Log in"]

        XCTAssertTrue(
            loginButton.waitForExistence(timeout: 5),
            "Кнопка «Log in» в окне «Congratulations!» не появилась",
            file: file, line: line
        )

        loginButton.tap()
    }

    // MARK: Assertions

    func verifyCongratulationsModal(file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertTrue(
            app.alerts["Congratulations!"].waitForExistence(timeout: 5),
            "Модальное окно «Congratulations!» не появилось",
            file: file, line: line
        )
    }
}
