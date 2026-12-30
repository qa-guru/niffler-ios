//
//  CategorySelectionPage.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class CategorySelectionPage: BasePage {
    func selectCategory(_ category: String) {
        XCTContext.runActivity(named: "Нажимает на категорию: «\(category)»") { _ in
            app.buttons[category].tap()
        }
    }

    // MARK: - Add Category Alert

    // MARK: Input

    func typeNewCategoryName(_ name: String){
        XCTContext.runActivity(named: "Добавить название трате") { _ in
            app.textFields["Name"].typeText(name)
        }
    }

    // MARK: Actions

    func tapAddCategoryButton(file: StaticString = #filePath, line: UInt = #line) {
        XCTContext.runActivity(named: "Сохранение новой категории") { _ in
            let alert = app.alerts["Add category"]
            alert.buttons["Add"].tap()

            XCTAssertTrue(
                alert.waitForNonExistence(timeout: 5),
                "Диалог создания категории не закрылся",
                file: file, line: line
            )
        }
    }
}
