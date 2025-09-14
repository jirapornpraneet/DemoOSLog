//
//  ContentViewModel.swift
//  DemoOSLog
//
//  Created by miss.menut on 17/2/2568 BE.
//

import Foundation
import Combine

final class ContentViewModel: ObservableObject {
    lazy var log: Log = .init(self)
   
    func logDebug() {
        log.debug("result debug:")
    }

    func logInfo() {
        log.info("result info:")
    }
    
    func logNotice() {
        log.notice("result notice:")
    }
    
    func logEror() {
        log.error("result error:")
    }
    
    func logFault() {
        log.fault("result fault:")
    }
}
