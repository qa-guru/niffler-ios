//
//  FirstUiTests.swift
//  FirstUiTests
//
//  Created by Иван Сафронов on 18.12.2026.
//

import XCTest

final class FirstUiTests: XCTestCase {

    // MARK: - Properties

    var app: XCUIApplication!

    // MARK: - Setup

    override func setUp() {
        super.setUp()

        launchAppWithoutLogin()
    }

    // MARK: - Authorization Tests

    func test_LoginWithValidCredentials() {
        enterCredentials(login: "stage", password: "12345")
        tapLoginButton()
        verifyAtLeastOneSpendIsVisible()
    }

    func test_LoginWithInvalidPassword() {
        enterCredentials(login: "stage", password: "123456")
        tapLoginButton()
        verifyInvalidCredentialsError()
    }
    
    // MARK: - Spend Tests
    
    func test_NewUserHasZeroSpendTotal() {
        let userLogin = "Ivan-\(UUID().uuidString)"
        let userPassword = "12345"

        tapCreateNewAccountLink()
        verifyRegistrationScreenAppeared()
        fillRegistrationForm(login: userLogin, password: userPassword)
        tapSignUpButton()

        verifyCongratulationsModal()
        tapLoginButtonInCongratulationsModal()

        tapLoginButton()
        verifyZeroSpendTotal()
    }
    
    func test_NewUserAddsSpendWithNewCategory() {
        let userLogin = "Ivan-\(UUID().uuidString)"
        let userPassword = "12345"
        let amount = "100"
        let description = "GPT Astra 6.3 \(UUID().uuidString)"
        let category = "Нейронки"

        tapCreateNewAccountLink()
        verifyRegistrationScreenAppeared()
        fillRegistrationForm(login: userLogin, password: userPassword)
        tapSignUpButton()

        verifyCongratulationsModal()
        tapLoginButtonInCongratulationsModal()

        tapLoginButton()
        verifyZeroSpendTotal()
        
        tapAddSpendButton()
        enterSpendAmount(amount)
        tapDescriptionField()
        enterSpendDescription(description)
        tapSelectCategoryButton()
        typeNewCategoryName(category)
        tapAddCategoryButton()
        tapSaveSpendButton()

        verifySpend(amount: amount, category: category, description: description)
    }
    
    func test_AddSpendWithExistingCategory() {
        let amount = "100"
        let description = "GPT Astra 6.3 \(UUID().uuidString)"
        let category = "Покупки-test"

        enterCredentials(login: "stage", password: "12345")
        tapLoginButton()
        verifyAtLeastOneSpendIsVisible()
        tapAddSpendButton()
        enterSpendAmount(amount)
        tapDescriptionField()
        enterSpendDescription(description)
        tapSelectCategoryButton()
        selectCategory(category)
        tapSaveSpendButton()

        verifySpend(amount: amount, category: category, description: description)
    }

    // MARK: - Registration Tests

    func test_CreateNewAccount() {
        tapCreateNewAccountLink()
        verifyRegistrationScreenAppeared()
        fillRegistrationForm(login: "vanya\(Int.random(in: 100000...999999))", password: "12345")
        tapSignUpButton()

        verifyCongratulationsModal()
        // TODO: Добавить проверку успешной регистрации
    }

    func test_LoginAndPasswordTransferToRegistration() {
        enterCredentials(login: "stage", password: "12345")
        tapCreateNewAccountLink()
        verifyRegistrationScreenAppeared()
        verifyLoginTransferred("stage")
        togglePasswordVisibility()
        verifyPasswordTransferred("12345")
    }

    // MARK: - App Launch

    private func launchAppWithoutLogin() {
        XCTContext.runActivity(named: "Запуск приложения без авторизации") { _ in
            app = XCUIApplication()
            app.launchArguments = ["RemoveAuthOnStart"]
            app.launch()
        }
    }

    // MARK: - Login Page

    // MARK: Input

    private func enterCredentials(login: String, password: String) {
        XCTContext.runActivity(named: "Ввод логина «\(login)» и пароля «\(password)» для входа") { _ in
            app.textFields["userNameTextField"].tap()
            app.textFields["userNameTextField"].typeText(login)

            app.secureTextFields["passwordTextField"].tap()
            app.secureTextFields["passwordTextField"].typeText(password + "\n")
        }
    }

    // MARK: Actions

    private func tapLoginButton() {
        XCTContext.runActivity(named: "Нажатие на кнопку входа") { _ in
            app.buttons["loginButton"].tap()
        }
    }

    private func tapCreateNewAccountLink() {
        XCTContext.runActivity(named: "Нажатие на ссылку «Create new account»") { _ in
            app.staticTexts["Create new account"].tap()
        }
    }

    // MARK: Assertions

    private func verifyInvalidCredentialsError(file: StaticString = #filePath, line: UInt = #line) {
        XCTContext.runActivity(named: "Проверка сообщения об ошибке входа") { _ in
            XCTAssertTrue(
                app.staticTexts["Нет такого пользователя. Попробуйте другие данные"].waitForExistence(timeout: 4),
                "За 4 секунды не появилось сообщение «Нет такого пользователя. Попробуйте другие данные».",
                file: file, line: line
            )
        }
    }

    // MARK: - Registration Page

    // MARK: Input

    private func fillRegistrationForm(login: String, password: String) {
        XCTContext.runActivity(named: "Ввод логина «\(login)» и пароля «\(password)» с подтверждением при регистрации") { _ in
            app.textFields.matching(identifier: "userNameTextField").element(boundBy: 0).tap()
            app.textFields.matching(identifier: "userNameTextField").element(boundBy: 0).typeText(login)

            app.secureTextFields.matching(identifier: "passwordTextField").element(boundBy: 0).tap()
            app.secureTextFields.matching(identifier: "passwordTextField").element(boundBy: 0).typeText(password)

            app.secureTextFields["confirmPasswordTextField"].tap()
            app.secureTextFields["confirmPasswordTextField"].typeText(password + "\n")
        }
    }

    // MARK: Actions

    private func togglePasswordVisibility() {
        XCTContext.runActivity(named: "Переключение видимости пароля") { _ in
            app.buttons.matching(identifier: "passwordTextField").element(boundBy: 1).tap()
        }
    }

    private func tapSignUpButton() {
        XCTContext.runActivity(named: "Нажатие на кнопку «Sign Up»") { _ in
            app.buttons["Sign Up"].tap()
        }
    }

    // MARK: Assertions

    private func verifyRegistrationScreenAppeared(file: StaticString = #filePath, line: UInt = #line) {
        XCTContext.runActivity(named: "Проверка появления экрана регистрации") { _ in
            XCTAssertTrue(
                app.staticTexts["Sign Up"].waitForExistence(timeout: 4),
                "За 4 секунды не появился заголовок «Sign Up» на экране регистрации.",
                file: file, line: line
            )
        }
    }

    private func verifyLoginTransferred(_ login: String, file: StaticString = #filePath, line: UInt = #line) {
        XCTContext.runActivity(named: "Проверка переноса логина «\(login)» в форму регистрации") { _ in
            XCTAssertEqual(
                app.textFields.matching(identifier: "userNameTextField").element(boundBy: 0).value as? String, login,
                "Логин в форме регистрации не совпадает с логином, введённым при входе.",
                file: file, line: line
            )
        }
    }

    private func verifyPasswordTransferred(_ password: String, file: StaticString = #filePath, line: UInt = #line) {
        XCTContext.runActivity(named: "Проверка переноса пароля «\(password)» в форму регистрации") { _ in
            XCTAssertEqual(
                app.textFields["passwordTextField"].value as? String, password,
                "Пароль в форме регистрации не совпадает с паролем, введённым при входе.",
                file: file, line: line
            )
        }
    }

    // MARK: - Congratulations Alert

    // MARK: Actions

    private func tapLoginButtonInCongratulationsModal(file: StaticString = #filePath, line: UInt = #line) {
        let loginButton = app.alerts["Congratulations!"].buttons["Log in"]

        XCTAssertTrue(
            loginButton.waitForExistence(timeout: 5),
            "Кнопка «Log in» в окне «Congratulations!» не появилась",
            file: file, line: line
        )

        loginButton.tap()
    }

    // MARK: Assertions

    private func verifyCongratulationsModal(file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertTrue(
            app.alerts["Congratulations!"].waitForExistence(timeout: 5),
            "Модальное окно «Congratulations!» не появилось",
            file: file, line: line
        )
    }

    // MARK: - Spend List Page

    // MARK: Actions

    private func tapAddSpendButton() {
        XCTContext.runActivity(named: "Нажатие на кнопку «Добавить трату»") { _ in
            app.buttons["addSpendButton"].tap()
        }
    }

    // MARK: Assertions

    private func verifyZeroSpendTotal(file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertTrue(
            app.staticTexts["0 ₽"].waitForExistence(timeout: 5),
            "Сумма «0 ₽» не появилась",
            file: file, line: line
        )
    }

    private func verifyAtLeastOneSpendIsVisible(file: StaticString = #filePath, line: UInt = #line) {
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

    // MARK: - Add Spend Page

    // MARK: Input

    private func enterSpendAmount(_ amount: String) {
        XCTContext.runActivity(named: "Добавить название трате") { _ in
            app.textFields["amountField"].typeText(amount)
        }
    }

    private func enterSpendDescription(_ description: String) {
        XCTContext.runActivity(named: "Добавить название трате") { _ in
            app.textFields["descriptionField"].typeText(description)
        }
    }

    // MARK: Actions

    private func tapDescriptionField() {
        XCTContext.runActivity(named: "Нажать на поле «Описание»") { _ in
            app.textFields["descriptionField"].tap()
        }
    }

    private func tapSelectCategoryButton() {
        XCTContext.runActivity(named: "Нажатие на кнопку «Выбор категории»") { _ in
            app.buttons["Select category"].tap()
        }
    }

    private func tapSaveSpendButton() {
        XCTContext.runActivity(named: "Добавление новой траты") { _ in
            app.toolbars.buttons["Add"].tap()
        }
    }

    // MARK: - Category Selection Page

    private func selectCategory(_ category: String) {
        XCTContext.runActivity(named: "Нажимает на категорию: «\(category)»") { _ in
            app.buttons[category].tap()
        }
    }

    // MARK: - Add Category Alert

    // MARK: Input

    private func typeNewCategoryName(_ name: String){
        XCTContext.runActivity(named: "Добавить название трате") { _ in
            app.textFields["Name"].typeText(name)
        }
    }

    // MARK: Actions

    private func tapAddCategoryButton(file: StaticString = #filePath, line: UInt = #line) {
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
