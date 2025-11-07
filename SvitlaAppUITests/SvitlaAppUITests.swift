//
//  SvitlaAppUITests.swift
//  SvitlaAppUITests
//
//  Created by Manuel Alvarez on 06/11/2025.
//

import XCTest

final class SvitlaAppUITests: XCTestCase {

	override func setUpWithError() throws {
		continueAfterFailure = false
	}
	
	override func setUp() {
		super.setUp()
		continueAfterFailure = false
	}
	
	override func tearDownWithError() throws {
		// Teardown code
	}
	
	private func launchApp() -> XCUIApplication {
		let app = XCUIApplication()
		app.launchArguments = ["--uitesting"]
		app.launch()
		return app
	}
	
	// MARK: - Tests
	@MainActor
	func testLaunchPerformance() throws {
			// This measures how long it takes to launch your application.
		measure(metrics: [XCTApplicationLaunchMetric()]) {
			XCUIApplication().launch()
		}
	}
	
	@MainActor
	func testGuestUserCompleteFlow() throws {
		// STEP 1: Launch app and validate LoginView
		let app = launchApp()
		validateLoginViewElements(app: app)
		
		// STEP 2: Login as guest
		loginAsGuest(app: app)
		
		// STEP 3: Wait for and validate PostsListView
		waitForPostsListView(app: app)
		validatePostsListView(app: app, isGuest: true)
		
		// STEP 4: Open and validate UserInfoView modal
		openUserInfoModal(app: app)
		validateUserInfoModal(app: app)
		closeUserInfoModal(app: app)
		
		// STEP 5: Perform logout (with alert for guest)
		performLogout(app: app, isGuest: true)
		
		// STEP 6: Validate we're back on LoginView
		validateBackToLoginView(app: app)
	}
	
	@MainActor
	func testAuthenticatedUserCompleteFlow() throws {
		// STEP 1: Launch app and validate LoginView
		let app = launchApp()
		validateLoginViewElements(app: app)
		
		// STEP 2: Login with credentials
		loginWithCredentials(app: app, email: "test@gmail.com", password: "123456")
		
		// STEP 3: Wait for and validate PostsListView
		waitForPostsListView(app: app)
		validatePostsListView(app: app, isGuest: false)
		
		// STEP 4: Open and validate UserInfoView modal
		openUserInfoModal(app: app)
		validateUserInfoModal(app: app)
		closeUserInfoModal(app: app)
		
		// STEP 5: Perform logout (direct for authenticated users)
		performLogout(app: app, isGuest: false)
		
		// STEP 6: Validate we're back on LoginView
		validateBackToLoginView(app: app)
	}
	
	@MainActor
	func testLoginViewElementsAreVisible() throws {
		let app = launchApp()
		
		// Wait for login screen to appear
		let welcomeText = app.staticTexts["welcomeText"]
		_ = welcomeText.waitForExistence(timeout: 3)
		
		// Test all LoginView elements are accessible
		XCTAssertTrue(welcomeText.exists, "Welcome text should be visible")
		XCTAssertTrue(app.textFields["emailTextField"].exists, "Email field should be visible")
		XCTAssertTrue(app.secureTextFields["passwordTextField"].exists, "Password field should be visible")
		XCTAssertTrue(app.buttons["signInButton"].exists, "Sign In button should be visible")
		XCTAssertTrue(app.buttons["continueAsGuestButton"].exists, "Continue as guest button should be visible")
	}
	
	@MainActor
	func testSignInButtonIsEnabled() throws {
		let app = launchApp()
		
		let signInButton = app.buttons["signInButton"]
		_ = signInButton.waitForExistence(timeout: 3)
		XCTAssertTrue(signInButton.isEnabled, "Sign In button should be enabled by default")
	}
	
	@MainActor
	func testContinueAsGuestButtonIsEnabled() throws {
		let app = launchApp()
		
		let continueAsGuestButton = app.buttons["continueAsGuestButton"]
		_ = continueAsGuestButton.waitForExistence(timeout: 3)
		XCTAssertTrue(continueAsGuestButton.isEnabled, "Continue as guest button should be enabled")
	}
}

// MARK: - Extension - Helpers functions:
extension SvitlaAppUITests {
	
	private func validateLoginViewElements(app: XCUIApplication) {
		let welcomeText = app.staticTexts["welcomeText"]
		_ = welcomeText.waitForExistence(timeout: 3)
		
		XCTAssertTrue(welcomeText.exists, "Welcome text should exist")
		XCTAssertEqual(welcomeText.label, "Welcome 👋")
		
		let emailTextField = app.textFields["emailTextField"]
		XCTAssertTrue(emailTextField.exists, "Email text field should exist")
		
		let passwordTextField = app.secureTextFields["passwordTextField"]
		XCTAssertTrue(passwordTextField.exists, "Password text field should exist")
		
		let signInButton = app.buttons["signInButton"]
		XCTAssertTrue(signInButton.exists, "Sign In button should exist")
		
		let continueAsGuestButton = app.buttons["continueAsGuestButton"]
		XCTAssertTrue(continueAsGuestButton.exists, "Continue as guest button should exist")
	}
	
	private func loginAsGuest(app: XCUIApplication) {
		let continueAsGuestButton = app.buttons["continueAsGuestButton"]
		continueAsGuestButton.tap()
	}
	
	private func loginWithCredentials(app: XCUIApplication, email: String, password: String) {
		let emailTextField = app.textFields["emailTextField"]
		emailTextField.tap()
		emailTextField.typeText(email)
		
		let passwordTextField = app.secureTextFields["passwordTextField"]
		passwordTextField.tap()
		passwordTextField.typeText(password)
		
		let signInButton = app.buttons["signInButton"]
		signInButton.tap()
	}
	
	private func waitForPostsListView(app: XCUIApplication) {
		let postsNavTitle = app.navigationBars["Posts"]
		let exists = postsNavTitle.waitForExistence(timeout: 5)
		XCTAssertTrue(exists, "Posts navigation bar should exist after login")
	}
	
	private func validatePostsListView(app: XCUIApplication, isGuest: Bool) {
		let exitButton = app.buttons["exitButton"]
		XCTAssertTrue(exitButton.exists, "Exit button should exist in toolbar")
		
			// Wait for posts to load
		let loadingIndicator = app.progressIndicators["loadingIndicator"]
		if loadingIndicator.exists {
			let loadingDisappeared = NSPredicate(format: "exists == false")
			let expectation = XCTNSPredicateExpectation(predicate: loadingDisappeared, object: loadingIndicator)
			let result = XCTWaiter().wait(for: [expectation], timeout: 10)
			XCTAssertEqual(result, .completed, "Loading should complete")
		}
		
			// Verify posts are loaded
		let postsScrollView = app.scrollViews["postsScrollView"]
		let emptyPostsView = app.otherElements["emptyPostsView"]
		XCTAssertTrue(postsScrollView.exists || emptyPostsView.exists, "Either posts or empty state should be visible")
	}
	
	private func openUserInfoModal(app: XCUIApplication) {
		sleep(1) // Give UI time to settle
		let allTexts = app.staticTexts.allElementsBoundByIndex
		var tappedUsername = false
		
		for text in allTexts {
				// Look for short text that's likely a username
			if text.label.count > 3 && text.label.count < 30 && text.isHittable {
					// Skip navigation titles and common UI elements
				if text.label != "Posts" && text.label != "Exit" && text.label != "Logout" {
					text.tap()
					tappedUsername = true
					break
				}
			}
		}
		XCTAssertTrue(tappedUsername, "Should have tapped a username to open modal")
	}
	
	private func validateUserInfoModal(app: XCUIApplication) {
		let background = app.otherElements["userInfoModalBackground"]
		let backgroundExists = background.waitForExistence(timeout: 3)
		XCTAssertTrue(backgroundExists, "UserInfo modal background should appear after tapping username")
		
		let modalContent = app.otherElements["userInfoModalContent"]
		XCTAssertTrue(modalContent.exists, "UserInfo modal content should be visible")
	}
	
	private func closeUserInfoModal(app: XCUIApplication) {
		let background = app.otherElements["userInfoModalBackground"]
		background.tap()
		
			// Verify modal is dismissed
		let modalContent = app.otherElements["userInfoModalContent"]
		let modalDismissed = NSPredicate(format: "exists == false")
		let dismissExpectation = XCTNSPredicateExpectation(predicate: modalDismissed, object: modalContent)
		let dismissResult = XCTWaiter().wait(for: [dismissExpectation], timeout: 2)
		XCTAssertEqual(dismissResult, .completed, "Modal should be dismissed after tapping background")
		
			// Verify we're still on PostsListView
		let postsNavTitle = app.navigationBars["Posts"]
		XCTAssertTrue(postsNavTitle.exists, "Should still be on Posts view after closing modal")
	}
	
	private func performLogout(app: XCUIApplication, isGuest: Bool) {
		let exitButton = app.buttons["exitButton"]
		
		if isGuest {
				// Guest users see an alert
			exitButton.tap()
			
			let alert = app.alerts["Thank you for trailing this app"]
			let alertExists = alert.waitForExistence(timeout: 2)
			XCTAssertTrue(alertExists, "Alert should appear when Exit is pressed")
			
				// Validate alert buttons
			let cancelButton = alert.buttons["Cancel"].firstMatch
			let alertExitButton = alert.buttons["Exit"].firstMatch
			XCTAssertTrue(cancelButton.exists, "Cancel button should exist in alert")
			XCTAssertTrue(alertExitButton.exists, "Exit button should exist in alert")
			
				// Test cancel flow
			cancelButton.tap()
			let postsNavTitle = app.navigationBars["Posts"]
			XCTAssertTrue(postsNavTitle.exists, "Should still be on Posts view after canceling")
			
				// Try again and confirm
			exitButton.tap()
			let alertExistsAgain = alert.waitForExistence(timeout: 2)
			XCTAssertTrue(alertExistsAgain, "Alert should appear again")
			
			let confirmExitButton = alert.buttons["Exit"].firstMatch
			confirmExitButton.tap()
		} else {
				// Authenticated users logout directly
			exitButton.tap()
		}
	}
	
	private func validateBackToLoginView(app: XCUIApplication) {
		let welcomeTextAgain = app.staticTexts["welcomeText"]
		let backToLogin = welcomeTextAgain.waitForExistence(timeout: 3)
		XCTAssertTrue(backToLogin, "Should return to LoginView after logout")
		XCTAssertTrue(welcomeTextAgain.exists, "Welcome text should exist after returning to login")
		
		let continueAsGuestButtonAgain = app.buttons["continueAsGuestButton"]
		XCTAssertTrue(continueAsGuestButtonAgain.exists, "Continue as guest button should exist after logout")
	}
}
