//
//  ProfilePage.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class ProfilePage: BasePage {
    
    // MARK: Input
    
    @discardableResult
    func fillProfileForm(name: String, surname: String) -> Self {
        XCTContext.runActivity(named: "Ввод имени «\(name)» и фамилии «\(surname)» в профиле") { _ in
            app.textFields.element(matching: NSPredicate(format: "placeholderValue == 'Name'")).tap()
            app.textFields.element(matching: NSPredicate(format: "placeholderValue == 'Name'")).typeText(name)
            
            app.textFields.element(matching: NSPredicate(format: "placeholderValue == 'Surname'")).tap()
            app.textFields.element(matching: NSPredicate(format: "placeholderValue == 'Surname'")).typeText(surname + "\n")
        }
        return self
    }
    
    // MARK: Actions
    
    @discardableResult
    func tapProfileButton() -> Self {
        XCTContext.runActivity(named: "Нажатие на кнопку «Profile» в меню") { _ in
            app.buttons["Profile"].tap()
        }
        return self
    }
    
    @discardableResult
    func selectCurrency(_ currency: String) -> Self {
        XCTContext.runActivity(named: "Выбор валюты «\(currency)»") { _ in
            app.segmentedControls.buttons[currency].tap()
        }
        return self
    }
    
    @discardableResult
    func tapSubmitButton() -> Self {
        XCTContext.runActivity(named: "Нажатие на кнопку «Submit»") { _ in
            app.buttons["Submit"].tap()
        }
        return self
    }
    
    @discardableResult
    func selectCategory(_ category: String) -> Self {
        XCTContext.runActivity(named: "Выбор категории «\(category)»") { _ in
            app.collectionViews.cells.staticTexts[category].tap()
        }
        return self
    }
}
