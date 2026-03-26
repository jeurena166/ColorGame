//
//  UserData.swift
//  ColorGame
//
//  Created by Jean Urena on 5/6/26.
//

import SwiftData
import Foundation

@Model
class UserData{
    
    var id: String
    var name: String
    
    init(name: String){
        
        self.id = UUID().uuidString
        self.name = name
    }
}
