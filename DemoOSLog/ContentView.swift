//
//  ContentView.swift
//  DemoOSLog
//
//  Created by miss.menut on 17/2/2568 BE.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ContentViewModel()
    
    var body: some View {
        VStack {
            Text("OSLog")
            
            Button("Log Debug") {
                viewModel.logDebug()
            }
            .buttonStyle(.bordered)
            
            Button("Log Info") {
                viewModel.logInfo()
            }
            .buttonStyle(.bordered)
            
            Button("Log Notice") {
                viewModel.logNotice()
            }
            .buttonStyle(.bordered)
            
            Button("Log Error") {
                viewModel.logEror()
            }
            .buttonStyle(.bordered)
            
            Button("Log Fault") {
                viewModel.logFault()
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
