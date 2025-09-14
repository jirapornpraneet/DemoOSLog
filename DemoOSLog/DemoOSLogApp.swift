//
//  DemoOSLogApp.swift
//  DemoOSLog
//
//  Created by miss.menut on 17/2/2568 BE.
//

import SwiftUI

@main
struct DemoOSLogApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
