import SwiftUI

// MARK: - Vibe Card Model
struct VibeCard: Identifiable {
    let id = UUID()
    let avatarIcon: String      // SF Symbol representation of a serene avatar
    let avatarColor: Color      // Pastel background for avatar
    let pseudonym: String       // e.g. "Serene Fern", "Calm River"
    let emotionalStatus: String // e.g. "Overwhelmed"
    let bio: String
    let topics: [String]
    let triggerWarning: String? // Optional trigger warning context
}

struct DiscoveryView: View {
    // Mock Data representing Shared Stories / Vibes
    @State private var cards: [VibeCard] = [
        VibeCard(
            avatarIcon: "leaf.fill",
            avatarColor: Color.weHereTheme.sageGreen.opacity(0.2),
            pseudonym: "Serene Fern",
            emotionalStatus: "Seeking Calm",
            bio: "Burned out from corporate tech. Trying to find balance and practice mindfulness. Let's chat about setting healthy boundaries.",
            topics: ["Burnout", "Stress"],
            triggerWarning: nil
        ),
        VibeCard(
            avatarIcon: "cloud.sun.fill",
            avatarColor: Color.weHereTheme.primaryLight.opacity(0.3),
            pseudonym: "Glimmer of Hope",
            emotionalStatus: "Overwhelmed with Grief",
            bio: "Lost a close family member recently. Most days are okay, but today feels really heavy. Looking for someone who understands dealing with sudden grief.",
            topics: ["Grief", "Depression"],
            triggerWarning: "Loss / Grief"
        ),
        VibeCard(
            avatarIcon: "moon.stars.fill",
            avatarColor: Color.purple.opacity(0.15),
            pseudonym: "Midnight Moon",
            emotionalStatus: "Anxious & Restless",
            bio: "Generalized anxiety makes it hard to sleep sometimes. Just looking to share stories and vent with someone who understands night-time anxiety spirals.",
            topics: ["Anxiety", "Loneliness"],
            triggerWarning: nil
        ),
        VibeCard(
            avatarIcon: "wind",
            avatarColor: Color.weHereTheme.warmPeach.opacity(0.3),
            pseudonym: "Gentle Breeze",
            emotionalStatus: "Taking It Day by Day",
            bio: "Recovering from a difficult relationship transition. Focusing on self-love, healing my inner child, and finding peaceful hobbies.",
            topics: ["Relationships", "Self-Esteem"],
            triggerWarning: nil
        )
    ]
    
    // Tracking active swipes/connections to trigger "Take a Breath"
    @State private var swipeCount = 0
    @State private var showBreathingPrompt = false
    
    // Manage current card showing
    @State private var currentCardIndex = 0
    
    var body: some View {
        ZStack {
            Color.weHereTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("The Connection")
                            .font(.system(.largeTitle, design: .rounded).weight(.bold))
                            .foregroundColor(Color.weHereTheme.textPrimary)
                        
                        Text("Shared Stories & Vibes")
                            .font(.system(.subheadline, design: .rounded))
                            .foregroundColor(Color.weHereTheme.textSecondary)
                    }
                    Spacer()
                    
                    // Quick Emergency/Sanctuary hotline link
                    Button(action: {
                        // Action for immediate support
                    }) {
                        Image(systemName: "heart.text.square.fill")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundColor(Color.weHereTheme.primary)
                            .padding(10)
                            .background(Color.weHereTheme.primary.opacity(0.1))
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                
                // Active Card / Empty State Container
                ZStack {
                    if currentCardIndex < cards.count {
                        VibeCardView(card: cards[currentCardIndex]) { isConnected in
                            handleDecision(connected: isConnected)
                        }
                        .transition(.asymmetric(
                            insertion: .opacity.combined(with: .scale(scale: 0.95)),
                            removal: .move(edge: .leading).combined(with: .opacity)
                        ))
                    } else {
                        // Peaceful Empty State
                        VStack(spacing: 16) {
                            Image(systemName: "sparkles")
                                .font(.system(size: 48))
                                .foregroundColor(Color.weHereTheme.primaryLight)
                            
                            Text("That's everyone for now")
                                .font(.system(.headline, design: .rounded))
                                .foregroundColor(Color.weHereTheme.textPrimary)
                            
                            Text("Take a moment to rest. New souls will share their stories soon.")
                                .font(.system(.subheadline, design: .rounded))
                                .foregroundColor(Color.weHereTheme.textSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 40)
                            
                            Button(action: {
                                withAnimation(.spring()) {
                                    currentCardIndex = 0
                                    swipeCount = 0
                                }
                            }) {
                                Text("Refresh Stories")
                                    .font(.system(.subheadline, design: .rounded).weight(.semibold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 24)
                                    .padding(.vertical, 12)
                                    .background(Color.weHereTheme.primary)
                                    .clipShape(Capsule())
                            }
                            .padding(.top, 8)
                        }
                        .frame(maxWidth: .infinity, maxHeight: 450)
                        .background(Color.weHereTheme.cardBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
                        .shadow(color: Color.black.opacity(0.02), radius: 10, x: 0, y: 5)
                        .padding(.horizontal, 24)
                    }
                }
                .frame(maxHeight: .infinity)
                
                Spacer(minLength: 80) // Account for floating tab bar height
            }
            
            // Full-screen breathing overlay
            if showBreathingPrompt {
                BreathingExerciseOverlay(isPresented: $showBreathingPrompt)
                    .transition(.opacity)
            }
        }
    }
    
    // Handle user's swipe or button action
    private func handleDecision(connected: Bool) {
        let impact = UIImpactFeedbackGenerator(style: .medium)
        impact.impactOccurred()
        
        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
            currentCardIndex += 1
            swipeCount += 1
        }
        
        // Trigger breathing exercise after 3 swipes/passes to prevent doom scrolling
        if swipeCount >= 3 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                withAnimation(.easeInOut(duration: 0.6)) {
                    showBreathingPrompt = true
                }
            }
        }
    }
}

// MARK: - Individual Vibe Card View
struct VibeCardView: View {
    let card: VibeCard
    var onDecision: (Bool) -> Void // True = Connect, False = Pass
    
    @State private var isBlurred = false
    @State private var revealRequested = false
    
    init(card: VibeCard, onDecision: @escaping (Bool) -> Void) {
        self.card = card
        self.onDecision = onDecision
        // If there's a trigger warning, start blurred
        self._isBlurred = State(initialValue: card.triggerWarning != nil)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Profile & Avatar Info
            HStack(spacing: 16) {
                // Anonymous serene avatar representation
                Circle()
                    .fill(card.avatarColor)
                    .frame(width: 60, height: 60)
                    .overlay(
                        Image(systemName: card.avatarIcon)
                            .font(.system(size: 28))
                            .foregroundColor(Color.weHereTheme.primary)
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(card.pseudonym)
                        .font(.system(.title3, design: .rounded).weight(.bold))
                        .foregroundColor(Color.weHereTheme.textPrimary)
                    
                    // Soft pill showing emotional state
                    Text(card.emotionalStatus)
                        .font(.system(.caption, design: .rounded).weight(.semibold))
                        .foregroundColor(Color.weHereTheme.primary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.weHereTheme.primary.opacity(0.1))
                        .clipShape(Capsule())
                }
                Spacer()
            }
            .padding(.horizontal, 24)
            .padding(.top, 24)
            
            Divider()
                .background(Color.weHereTheme.textSecondary.opacity(0.1))
                .padding(.vertical, 20)
                .padding(.horizontal, 24)
            
            // Story Content (with Blur/Trigger Warning support)
            ZStack {
                // Blurred Content Cover
                if isBlurred, let warning = card.triggerWarning {
                    VStack(spacing: 16) {
                        Image(systemName: "exclamationmark.shield.fill")
                            .font(.system(size: 40))
                            .foregroundColor(Color.weHereTheme.warmPeach)
                        
                        Text("Sensitive Content")
                            .font(.system(.headline, design: .rounded))
                            .foregroundColor(Color.weHereTheme.textPrimary)
                        
                        Text("May contain mentions of: \(warning)")
                            .font(.system(.caption, design: .rounded))
                            .foregroundColor(Color.weHereTheme.textSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)
                        
                        Button(action: {
                            withAnimation(.easeInOut(duration: 0.5)) {
                                isBlurred = false
                                revealRequested = true
                            }
                        }) {
                            Text("Read Story")
                                .font(.system(.subheadline, design: .rounded).weight(.semibold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 10)
                                .background(Color.weHereTheme.primary)
                                .clipShape(Capsule())
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.weHereTheme.cardBackground)
                    .zIndex(1)
                }
                
                // Actual Bio and Topics (renders blurred in background if trigger is active)
                VStack(alignment: .leading, spacing: 16) {
                    Text(card.bio)
                        .font(.system(.body, design: .rounded))
                        .foregroundColor(Color.weHereTheme.textPrimary)
                        .lineSpacing(6)
                        .blur(radius: isBlurred ? 12 : 0)
                    
                    Spacer()
                    
                    // List of topics comfortable sharing
                    HStack(spacing: 8) {
                        ForEach(card.topics, id: \.self) { topic in
                            Text("#\(topic)")
                                .font(.system(.caption, design: .rounded).weight(.medium))
                                .foregroundColor(Color.weHereTheme.textSecondary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.weHereTheme.textSecondary.opacity(0.08))
                                .clipShape(Capsule())
                        }
                    }
                    .blur(radius: isBlurred ? 12 : 0)
                }
                .padding(.horizontal, 24)
            }
            .frame(maxHeight: .infinity)
            
            Divider()
                .background(Color.weHereTheme.textSecondary.opacity(0.1))
                .padding(.vertical, 20)
                .padding(.horizontal, 24)
            
            // Connection Action Bar (Connecting vs Passing)
            HStack(spacing: 40) {
                // Pass (Soft arrow for looking at next story)
                Button(action: { onDecision(false) }) {
                    HStack(spacing: 8) {
                        Image(systemName: "arrow.right")
                        Text("Next Story")
                    }
                    .font(.system(.subheadline, design: .rounded).weight(.semibold))
                    .foregroundColor(Color.weHereTheme.textSecondary)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 14)
                    .background(Color.weHereTheme.textSecondary.opacity(0.08))
                    .clipShape(Capsule())
                }
                
                // Connect (Soft handshake matching concept)
                Button(action: { onDecision(true) }) {
                    HStack(spacing: 8) {
                        Image(systemName: "hand.raised.fill") // Soft "reach out" or handshake symbol
                        Text("Connect")
                    }
                    .font(.system(.subheadline, design: .rounded).weight(.bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 28)
                    .padding(.vertical, 14)
                    .background(Color.weHereTheme.sageGreen)
                    .clipShape(Capsule())
                    .shadow(color: Color.weHereTheme.sageGreen.opacity(0.3), radius: 8, x: 0, y: 4)
                }
            }
            .padding(.bottom, 24)
        }
        .frame(maxWidth: .infinity, maxHeight: 480)
        .background(Color.weHereTheme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
        .shadow(color: Color.black.opacity(0.04), radius: 20, x: 0, y: 10)
        .padding(.horizontal, 24)
    }
}

// MARK: - Doom-scrolling Prevention: Breathing Overlay
struct BreathingExerciseOverlay: View {
    @Binding var isPresented: Bool
    
    @State private var scale: CGFloat = 1.0
    @State private var promptText = "Inhale"
    @State private var timeRemaining = 12
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        ZStack {
            // High opacity theme background to isolate the user
            Color.weHereTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Text("Take a Breath")
                    .font(.system(.largeTitle, design: .rounded).weight(.bold))
                    .foregroundColor(Color.weHereTheme.textPrimary)
                
                Text("You've been reading stories for a bit. Let's pause and breathe together.")
                    .font(.system(.body, design: .rounded))
                    .foregroundColor(Color.weHereTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                
                // Breathing Circle Animation
                ZStack {
                    Circle()
                        .fill(Color.weHereTheme.primary.opacity(0.1))
                        .frame(width: 220, height: 220)
                    
                    Circle()
                        .fill(Color.weHereTheme.primary.opacity(0.25))
                        .frame(width: 170, height: 170)
                        .scaleEffect(scale)
                    
                    Text(promptText)
                        .font(.system(.headline, design: .rounded).weight(.bold))
                        .foregroundColor(Color.weHereTheme.primary)
                }
                .frame(width: 240, height: 240)
                
                Text("\(timeRemaining)s remaining")
                    .font(.system(.subheadline, design: .rounded).weight(.medium))
                    .foregroundColor(Color.weHereTheme.textSecondary)
                
                if timeRemaining <= 0 {
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            isPresented = false
                        }
                    }) {
                        Text("Resume")
                            .font(.system(.headline, design: .rounded))
                            .foregroundColor(.white)
                            .padding(.horizontal, 40)
                            .padding(.vertical, 16)
                            .background(Color.weHereTheme.primary)
                            .clipShape(Capsule())
                    }
                }
            }
        }
        .onAppear {
            runBreathingCycle()
        }
        .onReceive(timer) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1
                updateBreathingPrompt()
            }
        }
    }
    
    private func runBreathingCycle() {
        // Inhale: 4 seconds scale up
        withAnimation(.easeInOut(duration: 4.0)) {
            scale = 1.3
        }
        
        // Hold: 4 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 4.0) {
            // Exhale: 4 seconds scale down
            withAnimation(.easeInOut(duration: 4.0)) {
                scale = 0.8
            }
        }
    }
    
    private func updateBreathingPrompt() {
        if timeRemaining > 8 {
            promptText = "Inhale..."
        } else if timeRemaining > 4 {
            promptText = "Hold..."
        } else if timeRemaining > 0 {
            promptText = "Exhale..."
        } else {
            promptText = "Peace"
        }
    }
}

// MARK: - Previews
struct DiscoveryView_Previews: PreviewProvider {
    static var previews: some View {
        DiscoveryView()
            .preferredColorScheme(.light)
        
        DiscoveryView()
            .preferredColorScheme(.dark)
    }
}
