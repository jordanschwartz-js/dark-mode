import AppKit

enum DarkMode {
	private static let prefix = #"tell application "System Events" to tell appearance preferences to"#
	static var runScript = runAppleScript

	static var isEnabled: Bool {
		get {
			runScript("\(prefix) get dark mode") == "true"
		}
		set {
			toggle(force: newValue)
		}
	}

	static func toggle(force: Bool? = nil) {
		let value = force.map(String.init) ?? "not dark mode"
		_ = runScript("\(prefix) set dark mode to \(value)")
	}
}
