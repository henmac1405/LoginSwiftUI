//
//  AuthUser.swift
//  LoginSwiftUI
//
//  Created by user on 13/04/26.
//

import Foundation
import Combine // Add this line
import CryptoKit
import SwiftUI

class AuthUser : ObservableObject {
    
    //1. membuat didchange
    var didChange = PassthroughSubject<AuthUser, Never>()
    
    
    
    
    @Published var isLoggedIn : Bool = false
    @Published var isLoading = false
    @Published var username : String = ""
    @Published var datauser = [DataUser]()
    @Published var isApiReachable = true {
        didSet {
            didChange.send(self)
        }
    }
//    let objectWillChange = ObservableObjectPublisher()
//    
//    @Published var datauser = [DataUser]() {
//        willSet {
//            objectWillChange.send()
//        }
//    }
    
    
    //2. rubah state
    @Published var isCorrect : Bool = true {
        didSet {
            didChange.send(self)
        }
    }
    
    func cekLogin(user_id: String, user_pin: String){
        guard let url = URL(string: "https://api-qr.transstudiomini.com/index.php/apiv4/Login") else { return }
        let body : [String : String] = ["user_id": user_id, "user_pin": user_pin.md5]
        
//        print(url)
//        print(user_pin.md5)
        
        guard let finalBody = try? JSONEncoder().encode(body) else {return}
         
        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        request.httpBody = finalBody
        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data, error == nil else {
                print("no data response")
                DispatchQueue.main.async {
                    self.isApiReachable = false
                }
                return }
//            print(data)
            //5. decode
            let result = try? JSONDecoder().decode(UserLogin.self, from: data)
//            print("decode")
            if let result = result {
                
                self.isLoading = false
                
                DispatchQueue.main.async {
//                    print(result)
                    if(result.status){
                        self.isLoggedIn = true
                        self.isCorrect = true
                        self.datauser = result.data
                        print(self.datauser)
                        print("status false")
                         
                    } else {
                        self.isCorrect = false
                        print("status true")
                    }
                }
            } else {
                self.isLoading = false
//                self.isApiReachable = false
                self.isCorrect = false
                DispatchQueue.main.async {
                    print("Invalod respon from web site")
                }
            }
        }.resume() 
        
    }
    
}

extension String {
    var md5: String {
        let data = Data(self.utf8)
        let digest = Insecure.MD5.hash(data: data)
        return digest.map { String(format: "%02hhx", $0) }.joined()
    }
}
