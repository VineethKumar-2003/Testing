//
//  ContentView.swift
//  Testing
//
//  Created by Vineeth Kumar G on 13/03/26.
//

import SwiftUI

struct ContentView: View {
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isFocused: Bool

    @State private var text = ""

    var body: some View {
        NavigationStack {
            TextEditor(text: $text)
                .focused($isFocused)
                .padding()
                .toolbar {
                    // MARK: - Top Toolbars

                    ToolbarItem(placement: .topBarLeading) {
                        Button(action: {
                            dismiss()
                        }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.primary)
                        }
                        .buttonStyle(.plain)
                    }

                    ToolbarItemGroup(placement: .topBarTrailing) {
                        Button(action: {
                            // Add Share Sheet action
                        }) {
                            Image(systemName: "square.and.arrow.up")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.primary)
                        }
                        .buttonStyle(.plain)

                        Button(action: {
                            // Add Menu here
                        }) {
                            Image(systemName: "ellipsis")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.primary)
                        }
                    }

                    // MARK: - Bottom Toolbars

                    ToolbarItemGroup(placement: .bottomBar) {
                        Button(action: {
                            // Add Formatting Menu
                        }) {
                            Image(systemName: "checklist")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.primary)
                        }

                        Button(action: {
                            // Add Attach Funtionality
                        }) {
                            Image(systemName: "paperclip")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.primary)
                        }

                        Button(action: {
                            // Add Pen popup action here
                        }) {
                            Image(systemName: "pencil.tip.crop.circle")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.primary)
                        }

                        Spacer()

                        Button(action: {
                            // Add new page functionality here
                        }) {
                            Image(systemName: "square.and.pencil")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.primary)
                        }
                    }
                }
        }
        .onTapGesture {
            isFocused = true
        }
    }
}

#Preview {
    ContentView()
}
