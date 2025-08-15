//
//  SearchView.swift
//  Github
//
//  Created by Bhupender Rawat on 14/08/25.
//

import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = SearchViewModel()
    
    var body: some View {
        VStack {
            TextField("Enter GitHub username", text: $viewModel.username)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            Button(action: { Task { await viewModel.searchUser() } }) {
                Text("Search")
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(viewModel.isLoading || viewModel.username.isEmpty ? Color.gray: Theme.accent)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .padding(.horizontal)
            .disabled(viewModel.isLoading || viewModel.username.isEmpty)
            
            if viewModel.isLoading {
                Spacer()
                ProgressView("Searching…")
                Spacer()
            } else if let user = viewModel.user {
                Spacer()
                NavigationLink(destination: UserDetailView(user: user)) {
                    HStack {
                        AsyncImage(url: URL(string: user.avatar_url)) { image in
                            image.resizable().scaledToFill()
                        } placeholder: {
                            Color.gray.opacity(0.3)
                        }
                        .frame(width: 50, height: 50)
                        .clipShape(Circle())
                        
                        Text(user.login)
                            .font(.headline)
                            .foregroundColor(Theme.primaryText)
                    }
                    .padding(.horizontal)
                }
                Spacer()
            } else if let errorMessage = viewModel.errorMessage {
                Spacer()
                Text(errorMessage).foregroundColor(.red)
                    .padding(.horizontal)
                Spacer()
            }
            
            Spacer()
        }
        .navigationTitle("GitHub Search")
        .background(Theme.background.ignoresSafeArea())
    }
}
