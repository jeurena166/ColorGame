//
//  PixelatedRectangle.swift
//  ColorGame
//
//  Created by Jean Urena on 3/26/26.
//

import SwiftUI

struct PixelatedRectangle: View{
    var text: String
    var fontSize: CGFloat
    var backgroundColor: Color
    var width: CGFloat
    var height: CGFloat
    var shadowOffsetX: CGFloat = 6
    var shadowOffsetY: CGFloat = 6
    
    var body: some View {
        ZStack {
            shadowBlock
            cardFace
        }
        .frame(width: width + shadowOffsetX, height: height + shadowOffsetY)
    }
    
    private var textContent: some View{
        VStack(alignment: .leading, spacing: 4) {
            Text(text)
                .font(Font.custom("Mario-Kart-DS", size: fontSize))
                .foregroundColor(.primary)
        }
    }
    
    private var shadowBlock: some View {
        Rectangle()
            .fill(Color.black)
            .frame(width: width, height: height)
            .offset(x: shadowOffsetX / 2, y: shadowOffsetY / 2)
    }

    private var cardFace: some View {
        Rectangle()
            .fill(backgroundColor)
            .frame(width: width, height: height)
            .overlay(cardContent)
            .offset(x: -(shadowOffsetX / 2), y: -(shadowOffsetY / 2))
    }
    
    private var cardContent: some View {
        HStack(spacing: 16) {
            textContent
            Spacer()
        }
        .padding(20)
    }
}
