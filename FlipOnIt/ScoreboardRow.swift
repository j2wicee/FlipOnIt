//

//  ScoreboardRow.swift

//  FlipOnIt

//

//  Created by Joshua  Evans  on 1/1/26.

//

import Foundation

import SwiftUI



struct ScoreboardRow : View {

    let playerName : String
    let wins : Int
    
    var body: some View {
        VStack(spacing: 8) {
            // Player name
            Text(playerName)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.primary)
            // Large score display
            Text("\(wins)")
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundColor(.white)
                .frame(width: 80, height: 70)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(wins == 4 ? Color.green : Color.gray)
                        .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.white.opacity(0.3), lineWidth: 1.5)
                )
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: wins)
            // Round indicators
            HStack(spacing: 4) {
                ForEach(0..<7, id: \.self) { i in
                    RoundBox(won: i < wins)
                }
            }
            .padding(.top, 2)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: wins)
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 8)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(.ultraThinMaterial)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.primary.opacity(0.08), lineWidth: 1)
        )

    }

}
