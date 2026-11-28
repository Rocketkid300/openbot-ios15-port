import Foundation

// DIAGNOSTIC BUILD: send uncaught Objective-C exceptions to the local test receiver. Revert after the fix.
@objc(DiagnosticExceptions)
final class DiagnosticExceptions: NSObject {
  override class func load() {
    NSSetUncaughtExceptionHandler { exception in
      let stack = exception.callStackSymbols.prefix(30).joined(separator: "\n")
      let text = "OBJC EXCEPTION \(exception.name.rawValue): \(exception.reason ?? "no reason")\n\(stack)"
      send(text)
    }
  }

  static func send(_ text: String) {
    guard let url = URL(string: "http://192.168.1.13:8787/diag") else { return }
    var request = URLRequest(url: url)
    request.httpMethod = "POST"
    request.setValue("text/plain", forHTTPHeaderField: "Content-Type")
    request.httpBody = text.data(using: .utf8)
    let done = DispatchSemaphore(value: 0)
    URLSession.shared.dataTask(with: request) { _, _, _ in done.signal() }.resume()
    _ = done.wait(timeout: .now() + 4)
  }
}
