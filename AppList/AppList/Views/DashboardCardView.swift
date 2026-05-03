//
//  DashboardView.swift
//  AppList
//
//  Created by Berg Limma on 26/04/26.
//

import SwiftUI

struct DashboardCardView: View {

    let title: String
    let value: String
    let systemImage: String

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: systemImage)
                .font(.title2)

            Text(value)
                .font(.title)
                .bold()

            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(18)
    }
}
