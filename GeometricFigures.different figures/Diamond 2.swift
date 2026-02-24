//
//  Diamond 2.swift
//  GeometricFigures.different figures
//
//  Created by zimmer_h on 2/23/26.
//


import SwiftUI

struct Diamond: Shape {
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
 
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))

        path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))

        path.addLine(to: CGPoint(x: rect.minX, y: rect.midY))
        
        path.closeSubpath()
        
        return path
    }
}

struct DiamondShapesView: View {
    
    var body: some View {
        VStack {
            Diamond()
                .fill (.blue)
        }
    }
}

#Preview {
    DiamondShapesView()
}
