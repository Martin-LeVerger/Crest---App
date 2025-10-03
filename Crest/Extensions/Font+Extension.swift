//
//  Font+Extension.swift
//  Crest
//
//  Created by Martin Gabillet on 03/10/2025.
//

import SwiftUI

extension Font {
    static func clashDisplayLight(size: CGFloat) -> Font {
        .custom("ClashDisplay-Light", size: size)
    }
    
    static func clashDisplayRegular(size: CGFloat) -> Font {
        .custom("ClashDisplay-Regular", size: size)
    }
    
    static func clashDisplayMedium(size: CGFloat) -> Font {
        .custom("ClashDisplay-Medium", size: size)
    }
    
    static func clashDisplayBold(size: CGFloat) -> Font {
        .custom("ClashDisplay-Bold", size: size)
    }
}
