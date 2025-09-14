//
//  LogConfig.swift
//  DemoOSLog
//
//  Created by miss.menut on 16/4/2568 BE.
//

public enum LogConfig {
    static var logLevel: LogLevelType = .none

    public static func setLogLevel(_ level: LogLevelType) {
        logLevel = level
    }
}
