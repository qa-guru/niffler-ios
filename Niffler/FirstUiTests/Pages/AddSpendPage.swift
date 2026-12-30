//
//  AddSpendPage.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class AddSpendPage: BasePage {
    // MARK: Input

    @discardableResult
    func enterSpendAmount(_ amount: String) -> Self {
        XCTContext.runActivity(named: "Добавить название трате") { _ in
            app.textFields["amountField"].typeText(amount)
        }
        return self
    }

    @discardableResult
    func enterSpendDescription(_ description: String) -> Self {
        XCTContext.runActivity(named: "Добавить название трате") { _ in
            app.textFields["descriptionField"].typeText(description)
        }
        return self
    }

    // MARK: Actions

    @discardableResult
    func tapDescriptionField() -> Self {
        XCTContext.runActivity(named: "Нажать на поле «Описание»") { _ in
            app.textFields["descriptionField"].tap()
        }
        return self
    }

    @discardableResult
    func tapSelectCategoryButton() -> Self {
        XCTContext.runActivity(named: "Нажатие на кнопку «Выбор категории»") { _ in
            app.buttons["Select category"].tap()
        }
        return self
    }

    @discardableResult
    func tapSaveSpendButton() -> Self {
        XCTContext.runActivity(named: "Добавление новой траты") { _ in
            app.toolbars.buttons["Add"].tap()
        }
        return self
    }
}
