import XCTest

final class Tests: XCTestCase {
	func testDarkMode() {
		var isDarkModeEnabled = false

		DarkMode.runScript = { source in
			if source.hasSuffix("get dark mode") {
				return String(isDarkModeEnabled)
			}

			if source.hasSuffix("set dark mode to true") {
				isDarkModeEnabled = true
			}

			if source.hasSuffix("set dark mode to false") {
				isDarkModeEnabled = false
			}

			if source.hasSuffix("set dark mode to not dark mode") {
				isDarkModeEnabled.toggle()
			}

			return nil
		}

		defer {
			DarkMode.runScript = runAppleScript
		}

		XCTAssertFalse(DarkMode.isEnabled)

		DarkMode.isEnabled = true
		XCTAssertTrue(DarkMode.isEnabled)

		DarkMode.isEnabled = false
		XCTAssertFalse(DarkMode.isEnabled)

		DarkMode.toggle()
		XCTAssertTrue(DarkMode.isEnabled)

		DarkMode.toggle(force: false)
		XCTAssertFalse(DarkMode.isEnabled)

		DarkMode.toggle(force: true)
		XCTAssertTrue(DarkMode.isEnabled)
	}
}
