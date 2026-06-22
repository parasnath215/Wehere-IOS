import SwiftUI

struct OnboardingView: View {
    // Callback to notify parent (ContentView) when onboarding is done
    var onComplete: () -> Void
    
    // Manage internal states for the multi-step flow
    @State private var currentState: OnboardingStep = .splash
    @State private var splashOpacity: Double = 0
    
    // User selections
    @State private var selectedTopics: Set<String> = []
    @State private var selectedIntents: Set<String> = []
    
    enum OnboardingStep {
        case splash
        case mission
        case topics
        case intent
    }
    
    var body: some View {
        ZStack {
            // Soft, calming background gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.weHereTheme.background,
                    Color.weHereTheme.primaryLight.opacity(0.15)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Step-by-step content
            VStack {
                switch currentState {
                case .splash:
                    splashView
                        .transition(.opacity)
                case .mission:
                    MissionCarouselView(onNext: {
                        withAnimation(.easeInOut(duration: 0.8)) {
                            currentState = .topics
                        }
                    })
                    .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity), removal: .move(edge: .leading).combined(with: .opacity)))
                case .topics:
                    TopicSelectionView(selectedTopics: $selectedTopics, onNext: {
                        withAnimation(.easeInOut(duration: 0.8)) {
                            currentState = .intent
                        }
                    })
                    .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity), removal: .move(edge: .leading).combined(with: .opacity)))
                case .intent:
                    IntentSelectionView(selectedIntents: $selectedIntents, onNext: onComplete)
                    .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity), removal: .move(edge: .leading).combined(with: .opacity)))
                }
            }
        }
        .onAppear {
            // 1. Fade in the Splash
            withAnimation(.easeIn(duration: 1.5)) {
                splashOpacity = 1.0
            }
            
            // 2. Hold for a moment, then transition to Mission
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                withAnimation(.easeInOut(duration: 1.0)) {
                    currentState = .mission
                }
            }
        }
    }
    
    // MARK: - Splash View
    private var splashView: some View {
        VStack(spacing: 24) {
            Image(systemName: "heart.fill") // A gentle heart icon
                .font(.system(size: 80))
                .foregroundColor(Color.weHereTheme.primary)
                // Subtle breathing shadow
                .shadow(color: Color.weHereTheme.primary.opacity(0.4), radius: 20, x: 0, y: 10)
            
            Text("WeHere")
                .font(.system(size: 44, weight: .bold, design: .rounded))
                .foregroundColor(Color.weHereTheme.textPrimary)
            
            Text("Connecting Minds,\nHealing Together.")
                .font(.system(.title3, design: .rounded).weight(.medium))
                .foregroundColor(Color.weHereTheme.textSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(6)
        }
        .opacity(splashOpacity)
    }
}

// MARK: - 1. Mission Carousel View
struct MissionCarouselView: View {
    let onNext: () -> Void
    @State private var selectedPage = 0
    
    let missions = [
        ("You’re Not Alone", "Join a supportive community that understands what you're going through.", "person.2.fill"),
        ("Real Conversations", "No small talk. Just genuine, deeply empathetic connections.", "bubble.left.and.bubble.right.fill"),
        ("Safe & Anonymous", "Your privacy is our priority. Share as much or as little as you want.", "lock.shield.fill")
    ]
    
    var body: some View {
        VStack {
            TabView(selection: $selectedPage) {
                ForEach(0..<missions.count, id: \.self) { index in
                    VStack(spacing: 30) {
                        // Soft Icon Container
                        Image(systemName: missions[index].2)
                            .font(.system(size: 70))
                            .foregroundColor(Color.weHereTheme.primary)
                            .padding()
                            .background(
                                Circle()
                                    .fill(Color.weHereTheme.primary.opacity(0.1))
                                    .frame(width: 160, height: 160)
                            )
                        
                        // Text Content
                        VStack(spacing: 12) {
                            Text(missions[index].0)
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(Color.weHereTheme.textPrimary)
                            
                            Text(missions[index].1)
                                .font(.system(.body, design: .rounded))
                                .foregroundColor(Color.weHereTheme.textSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 32)
                                .lineSpacing(4)
                        }
                    }
                    .tag(index)
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
            .onAppear {
                UIPageControl.appearance().currentPageIndicatorTintColor = UIColor(Color.weHereTheme.primary)
                UIPageControl.appearance().pageIndicatorTintColor = UIColor(Color.weHereTheme.primary.opacity(0.3))
            }
            
            // Soft CTA Button
            Button(action: {
                if selectedPage < missions.count - 1 {
                    withAnimation { selectedPage += 1 }
                } else {
                    let impact = UIImpactFeedbackGenerator(style: .soft)
                    impact.impactOccurred()
                    onNext()
                }
            }) {
                Text(selectedPage == missions.count - 1 ? "Begin Your Journey" : "Next")
                    .font(.system(.headline, design: .rounded))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(Color.weHereTheme.primary)
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .shadow(color: Color.weHereTheme.primary.opacity(0.3), radius: 10, x: 0, y: 5)
                    .padding(.horizontal, 32)
            }
            .padding(.bottom, 40)
            .padding(.top, 20)
        }
    }
}

// MARK: - 2. Topic Selection View
struct TopicSelectionView: View {
    @Binding var selectedTopics: Set<String>
    let onNext: () -> Void
    
    let availableTopics = ["Anxiety", "Burnout", "Grief", "Depression", "Relationships", "Loneliness", "Stress", "Self-Esteem", "Parenting"]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("What's on your mind?")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(Color.weHereTheme.textPrimary)
                .padding(.horizontal, 24)
                .padding(.top, 40)
            
            Text("Select the topics you feel comfortable discussing. You can always change this later.")
                .font(.system(.body, design: .rounded))
                .foregroundColor(Color.weHereTheme.textSecondary)
                .padding(.horizontal, 24)
            
            ScrollView(showsIndicators: false) {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    ForEach(availableTopics, id: \.self) { topic in
                        TopicPill(topic: topic, isSelected: selectedTopics.contains(topic)) {
                            let impact = UIImpactFeedbackGenerator(style: .light)
                            impact.impactOccurred()
                            if selectedTopics.contains(topic) {
                                selectedTopics.remove(topic)
                            } else {
                                selectedTopics.insert(topic)
                            }
                        }
                    }
                }
                .padding(24)
            }
            
            Button(action: onNext) {
                Text("Continue")
                    .font(.system(.headline, design: .rounded))
                    .foregroundColor(selectedTopics.isEmpty ? Color.weHereTheme.textSecondary : .white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(selectedTopics.isEmpty ? Color.weHereTheme.cardBackground : Color.weHereTheme.primary)
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(selectedTopics.isEmpty ? Color.weHereTheme.primary.opacity(0.3) : Color.clear, lineWidth: 1)
                    )
                    .padding(.horizontal, 32)
            }
            .disabled(selectedTopics.isEmpty)
            .padding(.bottom, 40)
        }
    }
}

// MARK: - Topic Pill Component
struct TopicPill: View {
    let topic: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(topic)
                .font(.system(.subheadline, design: .rounded).weight(.medium))
                .foregroundColor(isSelected ? .white : Color.weHereTheme.textPrimary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                // Use Sage Green for active states to keep it calming
                .background(isSelected ? Color.weHereTheme.sageGreen : Color.weHereTheme.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                .shadow(color: Color.black.opacity(isSelected ? 0.1 : 0.03), radius: 5, x: 0, y: 2)
        }
    }
}

// MARK: - 3. Intent Selection View
struct IntentSelectionView: View {
    @Binding var selectedIntents: Set<String>
    let onNext: () -> Void
    
    let intents = [
        ("Just Listening", "I want to be a supportive ear for someone else.", "ear"),
        ("Seeking Advice", "I need some guidance from someone who gets it.", "lightbulb.fill"),
        ("Venting", "I just need a safe space to let it all out.", "wind"),
        ("Mutual Support", "Looking for a two-way connection and shared growth.", "arrow.left.and.right")
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("What are you looking for?")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(Color.weHereTheme.textPrimary)
                .padding(.horizontal, 24)
                .padding(.top, 40)
            
            Text("This helps us match you with the right person.")
                .font(.system(.body, design: .rounded))
                .foregroundColor(Color.weHereTheme.textSecondary)
                .padding(.horizontal, 24)
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    ForEach(intents, id: \.0) { intent in
                        IntentRow(
                            title: intent.0,
                            description: intent.1,
                            iconName: intent.2,
                            isSelected: selectedIntents.contains(intent.0)
                        ) {
                            let impact = UIImpactFeedbackGenerator(style: .light)
                            impact.impactOccurred()
                            if selectedIntents.contains(intent.0) {
                                selectedIntents.remove(intent.0)
                            } else {
                                selectedIntents.insert(intent.0)
                            }
                        }
                    }
                }
                .padding(24)
            }
            
            Button(action: onNext) {
                Text("Enter Sanctuary")
                    .font(.system(.headline, design: .rounded))
                    .foregroundColor(selectedIntents.isEmpty ? Color.weHereTheme.textSecondary : .white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(selectedIntents.isEmpty ? Color.weHereTheme.cardBackground : Color.weHereTheme.primary)
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(selectedIntents.isEmpty ? Color.weHereTheme.primary.opacity(0.3) : Color.clear, lineWidth: 1)
                    )
                    .padding(.horizontal, 32)
            }
            .disabled(selectedIntents.isEmpty)
            .padding(.bottom, 40)
        }
    }
}

// MARK: - Intent Row Component
struct IntentRow: View {
    let title: String
    let description: String
    let iconName: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: iconName)
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? .white : Color.weHereTheme.primary)
                    .frame(width: 50, height: 50)
                    .background(
                        Circle()
                            .fill(isSelected ? Color.white.opacity(0.2) : Color.weHereTheme.primary.opacity(0.1))
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(.headline, design: .rounded))
                        .foregroundColor(isSelected ? .white : Color.weHereTheme.textPrimary)
                    
                    Text(description)
                        .font(.system(.subheadline, design: .rounded))
                        .foregroundColor(isSelected ? Color.white.opacity(0.8) : Color.weHereTheme.textSecondary)
                        .multilineTextAlignment(.leading)
                }
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.white)
                        .font(.system(size: 22))
                }
            }
            .padding(16)
            .background(isSelected ? Color.weHereTheme.primary : Color.weHereTheme.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: Color.black.opacity(isSelected ? 0.15 : 0.03), radius: 8, x: 0, y: 4)
        }
        // Button style plain prevents highlighting the whole row harshly on tap
        .buttonStyle(PlainButtonStyle()) 
    }
}

// MARK: - Previews
struct OnboardingView_Previews: PreviewProvider {
    static var previews: some View {
        OnboardingView(onComplete: {})
            .preferredColorScheme(.light)
        
        OnboardingView(onComplete: {})
            .preferredColorScheme(.dark)
    }
}
