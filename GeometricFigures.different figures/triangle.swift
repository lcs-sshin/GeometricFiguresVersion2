//
//  triangle.swift
//  GeometricFigures.different figures
//
//  Created by zimmer_h on 2/23/26.
//

import SwiftUI

struct Triangle: Shape {
    
    func path(in rect: CGRect) -> Path {
        var path = Path ()
        path.move(to: CGPoint(x: rect.midX, y:rect.minY))
        path.addLine(to:CGPoint(x:rect.minX, y: rect.maxY))
        path.addLine(to:CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to:CGPoint(x: rect.midX, y:rect.minY))
        path.closeSubpath()
        return path
    }
}

struct BuiltInShapesView: View {
        
    var body: some View {
        VStack {
            Triangle()
            Triangle()
        }
    }
    

}

#Preview {
    BuiltInShapesView()
        .padding()
}

