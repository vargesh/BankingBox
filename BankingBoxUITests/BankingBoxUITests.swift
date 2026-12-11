//
//  BankingBoxUITests.swift
//  BankingBoxUITests
//

import XCTest

final class BankingBoxUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testLoginValidationAndTabNavigationFlow() throws {
        let app = XCUIApplication()
        app.launch()

        let loginButton = app.buttons["login_submit_button"]
        XCTAssertTrue(loginButton.waitForExistence(timeout: 5))

        // Submitting empty credentials displays a validation error.
        loginButton.tap()
        let errorBanner = app.otherElements["login_error_banner"]
        let errorText = app.staticTexts["Please enter your username."]
        XCTAssertTrue(errorBanner.waitForExistence(timeout: 2) || errorText.waitForExistence(timeout: 2))

        // Enter demo credentials and log in.
        let usernameField = app.textFields["login_username_field"]
        XCTAssertTrue(usernameField.exists)
        usernameField.tap()
        usernameField.typeText("testuser")

        let passwordField = app.secureTextFields["login_password_field"]
        XCTAssertTrue(passwordField.exists)
        passwordField.tap()
        passwordField.typeText("Password123")

        loginButton.tap()

        // Tabs appear only after login.
        let tabBar = app.tabBars.firstMatch
        XCTAssertTrue(tabBar.waitForExistence(timeout: 5))

        // Switch tabs and verify selection state.
        let homeTab = tabBar.buttons["Home"]
        XCTAssertTrue(homeTab.exists)
        XCTAssertTrue(homeTab.isSelected)

        // Tap an account on Home to open Account Detail, then navigate back.
        let checkingAccount = app.staticTexts["Everyday Checking"]
        if checkingAccount.waitForExistence(timeout: 5) {
            checkingAccount.tap()
            XCTAssertTrue(app.staticTexts["Account Details"].waitForExistence(timeout: 3))
            app.navigationBars.buttons.element(boundBy: 0).tap()
            XCTAssertTrue(app.staticTexts["Total Balance"].waitForExistence(timeout: 3))
        }

        let paymentsTab = tabBar.buttons["Payments"]
        XCTAssertTrue(paymentsTab.exists)
        paymentsTab.tap()
        XCTAssertTrue(paymentsTab.isSelected)
        XCTAssertTrue(app.staticTexts["Activity"].waitForExistence(timeout: 2))

        let cardsTab = tabBar.buttons["Cards"]
        XCTAssertTrue(cardsTab.exists)
        cardsTab.tap()
        XCTAssertTrue(cardsTab.isSelected)
        XCTAssertTrue(app.staticTexts["Everyday Debit"].waitForExistence(timeout: 2))

        let profileTab = tabBar.buttons["Profile"]
        XCTAssertTrue(profileTab.exists)
        profileTab.tap()
        XCTAssertTrue(profileTab.isSelected)

        // Scroll down to the sign-out control at the end of the Profile list.
        app.swipeUp()
        let signOutButton = app.buttons["profile_sign_out_button"]
        XCTAssertTrue(signOutButton.waitForExistence(timeout: 3))
        signOutButton.tap()

        XCTAssertTrue(loginButton.waitForExistence(timeout: 5))
    }
}
