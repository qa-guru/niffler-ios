//
//  SpendListPage.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class SpendListPage: BasePage {
    // MARK: Actions

    func tapAddSpendButton() {
        XCTContext.runActivity(named: "Нажатие на кнопку «Добавить трату»") { _ in
            app.buttons["addSpendButton"].tap()
        }
    }

    // MARK: Assertions

    func verifyZeroSpendTotal(file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertTrue(
            app.staticTexts["0 ₽"].waitForExistence(timeout: 5),
            "Сумма «0 ₽» не появилась",
            file: file, line: line
        )
    }

    func verifyAtLeastOneSpendIsVisible(file: StaticString = #filePath, line: UInt = #line) {
        XCTContext.runActivity(named: "Проверка, что на экране расходов отображается не менее 1 траты") { _ in
            XCTAssertTrue(
                app.scrollViews.switches.firstMatch.waitForExistence(timeout: 40),
                "На экране расходов за 4 секунды не появилась ни одна трата.",
                file: file, line: line
            )
            XCTAssertGreaterThanOrEqual(
                app.scrollViews.switches.count, 1,
                "На экране расходов должно быть не менее 1 траты.",
                file: file, line: line
            )
        }
    }

    func verifySpend(
        amount: String,
        category: String,
        description: String,
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        let spend = app.otherElements
            .matching(identifier: "spendsList")
            .containing(.staticText, identifier: description)
            .firstMatch

        XCTAssertTrue(
            spend.staticTexts[description].waitForExistence(timeout: 5),
            "Неверное описание",
            file: file, line: line
        )
        XCTAssertTrue(
            spend.staticTexts[amount].exists,
            "Неверная сумма",
            file: file, line: line
        )
        XCTAssertTrue(
            spend.staticTexts[category].exists,
            "Неверная категория",
            file: file, line: line
        )
    }
}
