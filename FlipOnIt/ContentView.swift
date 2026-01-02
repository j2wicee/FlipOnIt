//
//  ContentView.swift
//  FlipOnIt
//
//  Created by Joshua  Evans  on 12/31/25.
//

import SwiftUI
struct ContentView: View {
    @StateObject private var game = FlipOnItViewModel()
    @State private var headsOption = "Heads"
    @State private var tailsOption = "Tails"
    @State private var statusMessage = "Tap flip to start!"
    @State var isFlipping = false

    var body: some View {
        
        ZStack {
           LinearGradient(colors: [.blue.opacity(0.1), .purple.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
           )
           .ignoresSafeArea()
            VStack(spacing: 20){
                HStack(spacing: 12) {
                    Image(systemName: "coloncurrencysign.circle.fill")
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundStyle(.yellow)
                        .shadow(radius: 2)
                    
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Flip On It")
                            .font(.largeTitle).bold()
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(.ultraThinMaterial)
                            )
                        Text("Pick your sides and flip!")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top)
                
                
                StyledTextField(placeholder: "Heads Option", text: $headsOption)
                
                StyledTextField(placeholder: "Tails Option", text: $tailsOption)
                
                
                
                Text(statusMessage)
                    .font(.headline)
                    .transition(.opacity)
                    .animation(.easeInOut(duration: 0.2),value:statusMessage)
                
                HStack(spacing: 8) {
                    ScoreboardRow(playerName: headsOption, wins: game.headsWins)
                    ScoreboardRow(playerName: tailsOption, wins: game.tailsWins)
                }
                
                Button {
                    isFlipping.toggle()
                    statusMessage = game.playRound(headsOption, tailsOption)
                } label: {
                    HStack {
                        Text("Flip Coin")
                        
                        Spacer()
                        
                        Image(systemName: "play.fill").foregroundColor(.white).padding(10).background(
                            Circle().fill(Color.white.opacity(0.25))
                        )
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: 350)
                    .padding()
                    .background(Color.blue.opacity(0.5))
                    .cornerRadius(20)
                    .shadow(radius: 5)
                }
                Button{
                    game.resetGame()
                    statusMessage = "Game restarted"
                } label: {
                    Text("Reset")
                    
                    Spacer()
                    
                    Image(systemName: "arrow.clockwise").foregroundColor(.white).padding(10).background(Circle().fill(Color.white.opacity(0.25)))
                    
                    
                }
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: 350 )
                .padding()
                .background(Color.red.opacity(0.5))
                .cornerRadius(20)
                .shadow(radius: 5)
            }
        }
        
    }
}

#Preview {
    ContentView()
}

