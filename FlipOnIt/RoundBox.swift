//
//  RoundBox.swift
//  FlipOnIt
//
//  Created by Joshua  Evans  on 1/1/26.
//

import Foundation
import SwiftUI

struct RoundBox : View {
    
    let won : Bool // round won?
    
    
    var body : some View {
        
        RoundedRectangle(cornerRadius: 8)
        
            .fill(won ? Color.green : Color.gray.opacity(0.25))
            .frame(width: 20.5 ,height: 20.5)
            .overlay(
                won ? Image(systemName: "checkmark") : nil
            )
            .animation(.spring(), value: won)
            
        
    }
}
