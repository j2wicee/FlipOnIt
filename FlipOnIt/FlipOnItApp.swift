//
//  FlipOnItApp.swift
//  FlipOnIt
//
//  Created by Joshua  Evans  on 12/31/25.
//
import Foundation
import SwiftUI
import Combine


// enumeration for the sides of the coin
enum CoinSide{
    case heads
    case tails
}
final class FlipOnItViewModel: ObservableObject {
    @Published var headsWins = 0
    @Published var tailsWins = 0
    @Published var calibrationDone = false
    @Published var lastFlip : CoinSide?
    //best of 7 series, so you need 4 wins to win the game
     let winsNeeded = 4
    
    func flipCoin() -> CoinSide {
        Bool.random() ? .heads : .tails // randomly chooses true or false, corresponding to heads and tails
    }
    func playRound(_ headsOption : String, _ tailsOption : String) -> String{
        
        if headsWins == winsNeeded || tailsWins == winsNeeded {
            resetGame()
        }
        let result = flipCoin()
        lastFlip = result
        
        if !calibrationDone {
            calibrationDone = true
            return "Calibration flip complete!"
        }
        
        switch result {
        case .heads:
            headsWins += 1
        case .tails:
            tailsWins += 1
        }
        
        let winnerName = (result == .heads) ? headsOption : tailsOption
        if (headsWins == winsNeeded){
            return "\(winnerName) wins the series!"
        }
        else if (tailsWins == winsNeeded){
            return "\(winnerName) wins the series!"
        }
        return "\(winnerName) wins this round."
    }
    func resetGame() {
        headsWins = 0
        tailsWins = 0
        calibrationDone = false
        lastFlip = nil
    }
    
    
}

@main
struct FlipOnItApp: App {
    @StateObject private var viewModel = FlipOnItViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}

