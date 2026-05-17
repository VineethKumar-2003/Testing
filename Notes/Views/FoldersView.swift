//
//  FoldersView.swift
//  Notes
//
//  Created by Vineeth Kumar G on 14/03/26.
//

import SwiftUI

struct FoldersView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 40) {
                NavigationLink {
                    // Navigate to detail view
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "scribble")
                            .foregroundStyle(.yellow)

                        Text("Quick Notes")

                        Spacer()

                        Text("2")
                            .foregroundStyle(.secondary)

                        Image(systemName: "chevron.right")
                            .foregroundStyle(.tertiary)
                    }
                    .padding()
                    .background(.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 40))
                }
                .padding(.top, 10)
                .tint(.primary)
                .padding(10)

                NavigationLink {
                    // Navigate to detail view
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "folder")
                            .foregroundStyle(.yellow)

                        Text("Notes")

                        Spacer()

                        Text("98")
                            .foregroundStyle(.secondary)

                        Image(systemName: "chevron.right")
                            .foregroundStyle(.tertiary)
                    }
                    .padding()
                    .background(.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 40))
                }
                .tint(.primary)
                .padding(10)

                NavigationLink {
                    // Navigate to gmail notes view
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "folder")
                            .foregroundStyle(.yellow)

                        Text("Gmail")

                        Spacer()

                        Text("0")
                            .foregroundStyle(.secondary)

                        Image(systemName: "chevron.right")
                            .foregroundStyle(.tertiary)
                    }
                    .padding()
                    .background(.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 40))
                }
                .tint(.primary)
                .padding(10)

                NavigationLink {
                    // Navigate
                } label: {
                    HStack {
                        HStack(spacing: 8) {
                            Text("Quick Notes")
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(.gray.opacity(0.2))
                                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                            Text("Ideas")
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(.gray.opacity(0.2))
                                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }

                        Spacer()

                        Image(systemName: "chevron.right")
                            .foregroundStyle(.tertiary)
                    }
                    .padding()
                    .background(.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 40))
                }
                .tint(.primary)

                Spacer()

                    
            }
            .navigationTitle("Folders")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button(action: {
                        // Add Folder Functionality
                    }) {
                        Image(systemName: "folder.badge.plus")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(.primary)
                    }

                    Button(action: {
                        // Add Edit Button Functionality
                    }) {
                        Text("Edit")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(.primary)
                    }
                }
            }
        }
    }
}

#Preview {
    FoldersView()
}
