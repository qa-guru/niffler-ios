//
//  CategorySelectionPage.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class CategorySelectionPage: BasePage {
    @discardableResult
    func selectCategory(_ category: String) -> Self {
        XCTContext.runActivity(named: "Нажимает на категорию: «\(category)»") { _ in
            app.buttons[category].tap()
        }
        return self
    }

    // MARK: - Add Category Alert

    // MARK: Input

    @discardableResult
    func typeNewCategoryName(_ name: String) -> Self {
        XCTContext.runActivity(named: "Добавить название трате") { _ in
            app.textFields["Name"].typeText(name)
        }
        return self
    }

    // MARK: Actions

    @discardableResult
    func tapAddCategoryButton(file: StaticString = #filePath, line: UInt = #line) -> Self {
        XCTContext.runActivity(named: "Сохранение новой категории") { _ in
            let alert = app.alerts["Add category"]
            alert.buttons["Add"].tap()

            XCTAssertTrue(
                alert.waitForNonExistence(timeout: 5),
                "Диалог создания категории не закрылся",
                file: file, line: line
            )
        }
        return self
    }
}
