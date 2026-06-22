import SwiftUI

struct ContentView: View {
    // App State
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding: Bool = false
    
    // Navigation state
    @State private var selectedTab: Tab = .discovery
    
    // Hide the native tab bar to implement our custom, soft UI tab bar
    init() {
        UITabBar.appearance().isHidden = true
    }
    
    var body: some View {
        Group {
            if hasCompletedOnboarding {
                mainAppView
                    .transition(.opacity)
            } else {
                OnboardingView(onComplete: {
                    withAnimation(.easeInOut(duration: 1.0)) {
                        hasCompletedOnboarding = true
                    }
                })
                .transition(.opacity)
            }
        }
    }
    
    // Extracted the main tab layout into its own variable for cleaner state management
    private var mainAppView: some View {
        ZStack(alignment: .bottom) {
            // Foundation background using our safe, calming theme
            Color.weHereTheme.background
                .ignoresSafeArea()
            
            // Main Content Area
            TabView(selection: $selectedTab) {
                DiscoveryView()
                    .tag(Tab.discovery)
                
                MessagesView()
                    .tag(Tab.messages)
                
                ProfileView()
                    .tag(Tab.profile)
            }
            
            // Custom Soft Bottom Tab Navigation
            CustomTabBar(selectedTab: $selectedTab)
        }
    }
}

// MARK: - Tab Configuration
enum Tab: String, CaseIterable {
    case discovery = "Connecting"
    case messages = "Safe Room"
    case profile = "Sanctuary"
    
    var iconName: String {
        switch self {
        case .discovery: return "sparkles"
        case .messages: return "bubble.left.and.bubble.right.fill"
        case .profile: return "leaf.fill"
        }
    }
}

// MARK: - Custom Soft Tab Bar
struct CustomTabBar: View {
    @Binding var selectedTab: Tab
    
    var body: some View {
        HStack {
            ForEach(Tab.allCases, id: \.rawValue) { tab in
                Spacer()
                
                VStack(spacing: 6) {
                    Image(systemName: tab.iconName)
                        .font(.system(size: 24, weight: selectedTab == tab ? .semibold : .regular))
                    
                    Text(tab.rawValue)
                        // Using SF Pro Rounded as requested for an approachable feel
                        .font(.system(.caption2, design: .rounded))
                        .fontWeight(selectedTab == tab ? .semibold : .medium)
                }
                .foregroundColor(selectedTab == tab ? Color.weHereTheme.primary : Color.weHereTheme.textSecondary)
                .onTapGesture {
                    // Fluid, breathing-like animation for tab switching
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                        selectedTab = tab
                    }
                    // Subtle haptic feedback for positive interaction
                    let impactMed = UIImpactFeedbackGenerator(style: .soft)
                    impactMed.impactOccurred()
                }
                
                Spacer()
            }
        }
        .padding(.vertical, 16)
        .padding(.bottom, safeAreaBottom)
        .background(Color.weHereTheme.cardBackground)
        // Generous corner radius, no aggressive edges
        .clipShape(RoundedRectangle(cornerRadius: 35, style: .continuous))
        .shadow(color: Color.black.opacity(0.04), radius: 15, x: 0, y: -5)
        .padding(.horizontal, 20)
        .padding(.bottom, 10)
    }
    
    // Helper to gracefully handle the bottom safe area for modern iPhones vs older ones
    private var safeAreaBottom: CGFloat {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            return window.safeAreaInsets.bottom > 0 ? 0 : 8
        }
        return 8
    }
}

// MARK: - Placeholder Views (To be expanded in future steps)
struct DiscoveryView: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("The Connection")
                .font(.system(.largeTitle, design: .rounded).weight(.bold))
                .foregroundColor(Color.weHereTheme.textPrimary)
            Text("Connecting Minds, Healing Together.")
                .font(.system(.subheadline, design: .rounded))
                .foregroundColor(Color.weHereTheme.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.weHereTheme.background)
    }
}

struct MessagesView: View {
    var body: some View {
        VStack {
            Text("The Safe Room")
                .font(.system(.largeTitle, design: .rounded).weight(.bold))
                .foregroundColor(Color.weHereTheme.textPrimary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.weHereTheme.background)
    }
}

struct ProfileView: View {
    var body: some View {
        VStack {
            Text("Your Sanctuary")
                .font(.system(.largeTitle, design: .rounded).weight(.bold))
                .foregroundColor(Color.weHereTheme.textPrimary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.weHereTheme.background)
    }
}

// MARK: - Previews
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .preferredColorScheme(.light)
        
        ContentView()
            .preferredColorScheme(.dark)
    }
}
