//
//  PostsListView.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import SwiftUI

struct PostsListView: View {
	
	@Environment(AuthService.self) private var authService
	@State var viewModel: PostsListViewModel
	@State private var showLogoutAlert = false
	
	var body: some View {
		NavigationStack {
			Group {
				if viewModel.isLoading {
					ProgressView("Loading Post...")
						.accessibilityIdentifier("loadingIndicator")
				} else if viewModel.posts.isEmpty {
					ContentUnavailableView(
						"No post",
						systemImage: "doc.text.magnifyingglass",
						description: Text("We can not found any post yet.")
					)
					.accessibilityIdentifier("emptyPostsView")
				} else {
					ScrollView {
						LazyVStack(spacing: 16) {
							ForEach(viewModel.posts) { post in
								PostRowView(
									post: post,
									user: viewModel.user(for: post.userId),
									onUserTap: {
										viewModel.selectedUser = viewModel.user(for: post.userId)
									}
								)
							}
						}
						.padding()
					}
					.accessibilityIdentifier("postsScrollView")
				}
			}
			.navigationTitle("Posts")
			.toolbar {
				ToolbarItem(placement: .topBarTrailing) {
					Button {
						if viewModel.isGuest {
							showLogoutAlert.toggle()
						} else {
							viewModel.logout()
						}
					} label: {
						Text(viewModel.isGuest ? "Exit" : "Logout")
					}
					.accessibilityIdentifier("exitButton")
				}
			}
			.task {
				await viewModel.loadData()
			}
			.overlay {
				if let selectedUser = viewModel.selectedUser {
					UserInfoView(user: selectedUser) {
						viewModel.selectedUser = nil
					}
				}
			}
			.alert("Thank you for trailing this app", isPresented: $showLogoutAlert) {
				Button("Cancel", role: .cancel) { }
					.accessibilityIdentifier("alertCancelButton")
				Button("Exit", role: .destructive) {
					viewModel.logout()
				}
				.accessibilityIdentifier("alertExitButton")
			}
		}
	}
}

#Preview {
	PostsListView(viewModel: PostsListViewModel(authService: AuthService()))
		.environment(AuthService())
}
