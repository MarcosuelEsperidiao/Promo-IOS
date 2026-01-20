//
//  SkeletonView.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 18/01/26.
//

import SwiftUI

// MARK: - Shimmer Effect

struct ShimmerEffect: ViewModifier {
    @State private var phase: CGFloat = 0

    func body(content: Content) -> some View {
        content
            .overlay(
                GeometryReader { geometry in
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.white.opacity(0.0),
                            Color.white.opacity(0.5),
                            Color.white.opacity(0.0)
                        ]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .frame(width: geometry.size.width * 2)
                    .offset(x: -geometry.size.width + (phase * geometry.size.width * 2))
                }
            )
            .clipped()
            .onAppear {
                withAnimation(
                    Animation.linear(duration: 1.5)
                        .repeatForever(autoreverses: false)
                ) {
                    phase = 1
                }
            }
    }
}

extension View {
    func shimmer() -> some View {
        modifier(ShimmerEffect())
    }
}

// MARK: - Skeleton Shapes

struct SkeletonBox: View {
    var width: CGFloat? = nil
    var height: CGFloat = 20
    var cornerRadius: CGFloat = 4

    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(Color.gray.opacity(0.3))
            .frame(width: width, height: height)
            .shimmer()
    }
}

struct SkeletonCircle: View {
    var size: CGFloat = 50

    var body: some View {
        Circle()
            .fill(Color.gray.opacity(0.3))
            .frame(width: size, height: size)
            .shimmer()
    }
}

// MARK: - Product Row Skeleton

struct ProductRowSkeleton: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header: Avatar + Name + Date
            HStack(alignment: .center) {
                SkeletonCircle(size: 50)

                SkeletonBox(width: 120, height: 16)
                    .padding(.leading, 8)

                Spacer()

                SkeletonBox(width: 80, height: 14)
            }

            // Location
            SkeletonBox(width: 200, height: 28)

            // Address
            SkeletonBox(width: 250, height: 18)

            // Price
            SkeletonBox(width: 100, height: 18)

            // Main Image
            SkeletonBox(height: 250, cornerRadius: 8)

            // Description
            VStack(alignment: .leading, spacing: 6) {
                SkeletonBox(height: 16)
                SkeletonBox(width: 280, height: 16)
            }

            Divider()
                .padding(.top, 12)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: .black.opacity(0.1), radius: 3, x: 0, y: 2)
        .padding(.horizontal)
    }
}

// MARK: - Skeleton List

struct ProductSkeletonList: View {
    var count: Int = 3

    var body: some View {
        LazyVStack(spacing: 16) {
            ForEach(0..<count, id: \.self) { _ in
                ProductRowSkeleton()
            }
        }
        .padding(.vertical)
    }
}

#Preview {
    ScrollView {
        ProductSkeletonList()
    }
}
