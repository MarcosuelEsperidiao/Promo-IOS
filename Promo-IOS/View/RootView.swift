//
//  RootView.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 23/08/25.
//

import SwiftUI

struct RootView: View {
    @AppStorage(StorageKeys.isAuthenticated) private var isAuthenticated = false

    var body: some View {
        Group {
            if isAuthenticated {
                LayoutUserView()
            } else {
                Login()
            }
        }
        .animation(.easeInOut, value: isAuthenticated)
    }
}
