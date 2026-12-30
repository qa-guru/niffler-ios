//
//  AddSpendPage.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class AddSpendPage: BasePage {
    // MARK: Input

    func enterSpendAmount(_ amount: String) {
        XCTContext.runActivity(named: "Добавить название трате") { _ in
            app.textFields["amountField"].typeText(amount)
        }
    }

    func enterSpendDescription(_ description: String) {
        XCTContext.runActivity(named: "Добавить название трате") { _ in
            app.textFields["descriptionField"].typeText(description)
        }
    }

    // MARK: Actions

    func tapDescriptionField() {
        XCTContext.runActivity(named: "Нажать на поле «Описание»") { _ in
            app.textFields["descriptionField"].tap()
        }
    }

    func tapSelectCategoryButton() {
        XCTContext.runActivity(named: "Нажатие на кнопку «Выбор категории»") { _ in
            app.buttons["Select category"].tap()
        }
    }

    func tapSaveSpendButton() {
        XCTContext.runActivity(named: "Добавление новой траты") { _ in
            app.toolbars.buttons["Add"].tap()
        }
    }
}
