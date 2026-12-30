//
//  ProfilePage.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

class ProfilePage: BasePage {
    
    // MARK: Input
    
    func fillProfileForm(name: String, surname: String) {
        XCTContext.runActivity(named: "Ввод имени «\(name)» и фамилии «\(surname)» в профиле") { _ in
            app.textFields.element(matching: NSPredicate(format: "placeholderValue == 'Name'")).tap()
            app.textFields.element(matching: NSPredicate(format: "placeholderValue == 'Name'")).typeText(name)
            
            app.textFields.element(matching: NSPredicate(format: "placeholderValue == 'Surname'")).tap()
            app.textFields.element(matching: NSPredicate(format: "placeholderValue == 'Surname'")).typeText(surname + "\n")
        }
    }
    
    // MARK: Actions
    
    func tapProfileButton() {
        XCTContext.runActivity(named: "Нажатие на кнопку «Profile» в меню") { _ in
            app.buttons["Profile"].tap()
        }
    }
    
    func selectCurrency(_ currency: String) {
        XCTContext.runActivity(named: "Выбор валюты «\(currency)»") { _ in
            app.segmentedControls.buttons[currency].tap()
        }
    }
    
    func tapSubmitButton() {
        XCTContext.runActivity(named: "Нажатие на кнопку «Submit»") { _ in
            app.buttons["Submit"].tap()
        }
    }
    
    func selectCategory(_ category: String) {
        XCTContext.runActivity(named: "Выбор категории «\(category)»") { _ in
            app.collectionViews.cells.staticTexts[category].tap()
        }
    }
}
