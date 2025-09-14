//
//  Logger.swift
//  DemoOSLog
//
//  Created by miss.menut on 17/2/2568 BE.
//
import OSLog

private let logQueue: DispatchQueue = .init(label: "com.demo.os.log", qos: .background)

public final class Log<T> {
    private let logger: Logger

    public init(_ object: T) {
        let objectType = type(of: object)
        let className = String(describing: objectType)
        if let anyclass = objectType as? AnyClass,
           let identifier = Bundle(for: anyclass).bundleIdentifier {
            logger = Logger(subsystem: identifier, category: className)
        } else {
            logger = Logger(subsystem: "unknown", category: className)
        }
    }

    private func log(level: OSLogType, _ message: String, at line: Int) {
        let message = "(at line \(line) \(message))"
        let configLevel = LogConfig.logLevel
        if level.rawValue >= configLevel.rawValue || configLevel == .all {
            if level.rawValue == LogLevelType.debug.rawValue ||
                level.rawValue == LogLevelType.info.rawValue {
                logger.log(level: level, "\(message, privacy: .public)")
            } else {
                logQueue.async {
                    self.logger.log(level: level, "\(message, privacy: .public)")
                }
            }
        }
    }

    public func debug(_ message: String, at line: Int = #line) {
        log(level: .debug, message, at: line)
    }

    public func info(_ message: String, at line: Int = #line) {
        log(level: .info, message, at: line)
    }

    public func notice(_ message: String, at line: Int = #line) {
        log(level: .default, message, at: line)
    }

    public func error(_ message: String, at line: Int = #line) {
        log(level: .error, message, at: line)
    }

    public func fault(_ message: String, at line: Int = #line) {
        log(level: .fault, message, at: line)
    }
}
