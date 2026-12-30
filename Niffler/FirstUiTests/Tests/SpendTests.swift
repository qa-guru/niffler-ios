//
//  SpendTests.swift
//  Niffler
//
//  Created by Иван Сафронов on 30.12.2026.
//

import XCTest

final class SpendTests: BaseTest {

    // MARK: - Spend Tests

    func test_NewUserHasZeroSpendTotal() {
        let userLogin = "Ivan-\(UUID().uuidString)"
        let userPassword = "12345"

        loginPage.tapCreateNewAccountLink()
        registrationPage.verifyRegistrationScreenAppeared()
        registrationPage.fillRegistrationForm(login: userLogin, password: userPassword)
        registrationPage.tapSignUpButton()
        congratulationsAlert.verifyCongratulationsModal()
        congratulationsAlert.tapLoginButtonInCongratulationsModal()
        loginPage.tapLoginButton()

        spendListPage.verifyZeroSpendTotal()
    }

    func test_NewUserAddsSpendWithNewCategory() {
        let userLogin = "Ivan-\(UUID().uuidString)"
        let userPassword = "12345"
        let amount = "100"
        let description = "GPT Astra 6.3 \(UUID().uuidString)"
        let category = "Нейронки"

        loginPage.tapCreateNewAccountLink()
        registrationPage.verifyRegistrationScreenAppeared()
        registrationPage.fillRegistrationForm(login: userLogin, password: userPassword)
        registrationPage.tapSignUpButton()
        congratulationsAlert.verifyCongratulationsModal()
        congratulationsAlert.tapLoginButtonInCongratulationsModal()
        loginPage.tapLoginButton()
        spendListPage.verifyZeroSpendTotal()

        spendListPage.tapAddSpendButton()
        addSpendPage.enterSpendAmount(amount)
        addSpendPage.tapDescriptionField()
        addSpendPage.enterSpendDescription(description)
        addSpendPage.tapSelectCategoryButton()
        categorySelectionPage.typeNewCategoryName(category)
        categorySelectionPage.tapAddCategoryButton()
        addSpendPage.tapSaveSpendButton()

        spendListPage.verifySpend(
            amount: amount,
            category: category,
            description: description
        )
    }

    func test_AddSpendWithExistingCategory() {
        let amount = "100"
        let description = "GPT Astra 6.3 \(UUID().uuidString)"
        let category = "Покупки-test"

        loginPage.enterCredentials(login: "stage", password: "12345")
        loginPage.tapLoginButton()
        spendListPage.verifyAtLeastOneSpendIsVisible()

        spendListPage.tapAddSpendButton()
        addSpendPage.enterSpendAmount(amount)
        addSpendPage.tapDescriptionField()
        addSpendPage.enterSpendDescription(description)
        addSpendPage.tapSelectCategoryButton()
        categorySelectionPage.selectCategory(category)
        addSpendPage.tapSaveSpendButton()

        spendListPage.verifySpend(
            amount: amount,
            category: category,
            description: description
        )
    }
}
