//
//  CoresEnvironment.swift
//  Nuko
//
//  Created by JuanDa on 28/08/2026.
//

import Foundation
import Combine

@MainActor
final class CoresEnvironment: ObservableObject {
    @Published private(set) var cores: [Core] = [] {
        didSet { updateCore() }
    }
    @Published var coreId: String? = nil {
        didSet { updateCore() }
    }
    @Published private(set) var core: Core? = nil

    private func updateCore() {
        let selectedCore = cores.first { $0.id == coreId }
        core = selectedCore

        if selectedCore == nil && coreId != nil {
            coreId = nil
        }
    }
    
    func refreshCores() async {
        do {
            cores = try await CoreService.getUserCores()
        } catch {
            print(error)
        }
    }
}
