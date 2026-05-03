//
//  DashboardView.swift
//  AppList
//
//  Created by Berg Limma on 26/04/26.
//

import SwiftUI
import Charts

struct DashboardView: View {

    let tasks: [TaskItem]

    private var completed: Int {
        tasks.filter { $0.isDone }.count
    }

    private var pending: Int {
        tasks.filter { !$0.isDone }.count
    }

    private var chartData: [(status: String, total: Int)] {
        [
            ("Concluídas", completed),
            ("Pendentes", pending)
        ]
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                HStack(spacing: 12) {
                    DashboardCardView(
                        title: "Total",
                        value: "\(tasks.count)",
                        systemImage: "list.bullet"
                    )

                    DashboardCardView(
                        title: "Feitas",
                        value: "\(completed)",
                        systemImage: "checkmark.circle.fill"
                    )

                    DashboardCardView(
                        title: "Pendentes",
                        value: "\(pending)",
                        systemImage: "clock.fill"
                    )
                }

                VStack(alignment: .leading, spacing: 16) {
                    Text("Produtividade")
                        .font(.title2)
                        .bold()

                    Chart(chartData, id: \.status) { item in
                        BarMark(
                            x: .value("Status", item.status),
                            y: .value("Total", item.total)
                        )
                    }
                    .frame(height: 260)
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(20)

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Dashboard")
    }
}
