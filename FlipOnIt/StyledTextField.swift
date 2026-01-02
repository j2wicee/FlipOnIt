//
//  StyledTextField.swift
//  FlipOnIt
//
//  Created by Joshua  Evans  on 1/2/26.
//

import Foundation
import SwiftUI

struct StyledTextField: View {
    let placeholder: String
    @Binding var text: String

    var body: some View {
        TextField(placeholder, text: $text)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray6))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.primary.opacity(0.3))
            )
            .padding(.horizontal)
    }
}
