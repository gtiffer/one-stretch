//
//  CompletionView.swift
//  One Stretch
//
//  Celebration screen shown after completing daily stretch
//

import SwiftUI

struct CompletionView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var stretchManager = StretchManager.shared
    @State private var animationScale = 0.5
    @State private var showConfetti = false
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            ZStack {
                Circle()
                    .fill(LinearGradient(
                        colors: [.green.opacity(0.3), .blue.opacity(0.3)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 200, height: 200)
                    .scaleEffect(animationScale)
                
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.green)
                    .scaleEffect(animationScale)
            }
            .onAppear {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                    animationScale = 1.0
                }
                showConfetti = true
            }
            
            VStack(spacing: 16) {
                Text("Great Job!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text(stretchManager.getStreakText())
                    .font(.title2)
                    .foregroundColor(.orange)
                
                Text("You've completed today's stretch")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                
                HStack(spacing: 40) {
                    VStack {
                        Text("\(stretchManager.userProgress.totalDaysCompleted)")
                            .font(.title)
                            .fontWeight(.bold)
                        Text("Total Days")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    VStack {
                        Text("\(stretchManager.userProgress.currentWeek)")
                            .font(.title)
                            .fontWeight(.bold)
                        Text("Current Week")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    VStack {
                        Text("\(stretchManager.userProgress.longestStreak)")
                            .font(.title)
                            .fontWeight(.bold)
                        Text("Best Streak")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.top)
            }
            
            Spacer()
            
            Button(action: { dismiss() }) {
                Text("Continue")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(Color.blue)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
        }
        .padding()
        .overlay(alignment: .top) {
            if showConfetti {
                ConfettiView()
                    .allowsHitTesting(false)
            }
        }
    }
}

struct ConfettiView: View {
    @State private var confettiPieces: [ConfettiPiece] = []
    
    var body: some View {
        GeometryReader { geometry in
            ForEach(confettiPieces) { piece in
                Image(systemName: piece.symbol)
                    .foregroundColor(piece.color)
                    .font(.system(size: piece.size))
                    .position(piece.position)
                    .opacity(piece.opacity)
            }
        }
        .onAppear {
            createConfetti()
        }
    }
    
    private func createConfetti() {
        for _ in 0..<30 {
            let piece = ConfettiPiece()
            confettiPieces.append(piece)
            
            withAnimation(.linear(duration: piece.duration)) {
                if let index = confettiPieces.firstIndex(where: { $0.id == piece.id }) {
                    confettiPieces[index].position.y = UIScreen.main.bounds.height + 50
                    confettiPieces[index].opacity = 0
                }
            }
        }
    }
}

struct ConfettiPiece: Identifiable {
    let id = UUID()
    let symbol: String
    let color: Color
    let size: CGFloat
    let duration: Double
    var position: CGPoint
    var opacity: Double = 1.0
    
    init() {
        let symbols = ["star.fill", "circle.fill", "triangle.fill", "diamond.fill"]
        let colors: [Color] = [.red, .blue, .green, .yellow, .orange, .purple, .pink]
        
        self.symbol = symbols.randomElement()!
        self.color = colors.randomElement()!
        self.size = CGFloat.random(in: 10...20)
        self.duration = Double.random(in: 2...4)
        self.position = CGPoint(
            x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
            y: -50
        )
    }
}