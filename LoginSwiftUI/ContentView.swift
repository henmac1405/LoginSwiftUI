//
//  ContentView.swift
//  LoginSwiftUI
//
//  Created by user on 13/04/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var userAuth : AuthUser
    var body: some View {
        if !userAuth.isLoggedIn {
            return AnyView(Login())
            
        } else {
            return AnyView(Home().animation(.easeIn))
        }
        
    }
}

struct Home : View {
    @EnvironmentObject var userAuth : AuthUser
    var body: some View {
        NavigationView{
            ZStack{
                Color.purple
                ForEach(self.userAuth.datauser){ row in 
                    Text("Welcome : \(row.user_name)").foregroundColor(.white)
                    .navigationBarTitle("home", displayMode: .inline)
                    .navigationBarItems(
                        trailing:
                            Button(action:{
                                self.userAuth.isLoggedIn=false
                                self.userAuth.isApiReachable=true
                            }){
                                Image(systemName: "arrowshape.turn.up.right")
                            }
                    )
            }
            }
        }
    }
}
struct Login : View {
    @EnvironmentObject var userAuth : AuthUser
    
    @State var username : String = ""
    @State var password : String = ""
    
    let lightGrayColor = Color(red: 239.0/255.0, green: 243.0/255.0, blue: 244.0/255.0, opacity: 1.0 )
    
    @State var isEmptyField = true
     
    
    var body : some View {
        ZStack {
            Color.white.edgesIgnoringSafeArea(.all)
            VStack {
                HStack{
                    HStack{
                        VStack {
                            Text("Hi").bold().font(.largeTitle).foregroundColor(.white)
                            Text("Welcome Back!").bold().font(.title).foregroundColor(.white)
                        }
                        Spacer()
                        Image("gembok3")
                            .resizable()
                            .frame(width: 120, height: 120)
                            .padding()
                    }
                    Spacer()
                }
                .frame(height: 120)
                .padding(30)
                .background(Color.purple)
                .clipShape(CustomeShape(corner: .bottomRight, radii: 50))
                .edgesIgnoringSafeArea(.top)
                
                
                //api error
                if !self.userAuth.isApiReachable {
                    HStack{
                        HStack{
                            Spacer()
                            Image(systemName: "exclamationmark.cloud").foregroundColor(.white)
                            Text("Situs Tidak Bisa di Jangkau").font(.body).foregroundColor(.white)
                            Spacer()
                        }
                        .padding()
                        .background(Color.red)
                        .cornerRadius(20)
                    }.padding()
                }
                
                //indikator
                if(self.userAuth.isLoading == true){
                    IndicatorVuew()
                }
                
                //form field
                VStack(alignment: .leading){
                    Text("User name / Email address")
                    TextField("username", text : $username)
                        .padding()
                        .cornerRadius(5)
                        .background(lightGrayColor)
                        .autocapitalization(.none)
                        .keyboardType(.emailAddress)
                    
                    Text("Password")
                    SecureField("password", text : $password)
                        .padding()
                        .cornerRadius(5)
                        .background(lightGrayColor)
                        .autocapitalization(.none)
                    
                    // salah password
                    if(!self.userAuth.isCorrect){
                        Text("Username dan password salah").foregroundColor(.red)
                    } else {
                        Text("").foregroundColor(.white)
                    }
                    
                    // field kosong
                    if (!self.isEmptyField) {
                        Text("Username dan password tidak boleh kosong").foregroundColor(.red)
                    }
                    
                    HStack {
                        Button(action : {}){
                            Text("Forgot Password")
                        }
                        Spacer()
                    }.padding([.top, .bottom],10)
                    
                    // Sign in Button
                    HStack{
                        Spacer()
                        Button(action:{
                            if (self.username.isEmpty || self.password.isEmpty ) {
                                isEmptyField = false
                            } else {
                                self.userAuth.isLoading = true
                                self.userAuth.cekLogin(user_id: self.username, user_pin: self.password)
                            }
                        }){
                            Text("Sign In").bold().font(.callout).foregroundColor(.white)
                        }
                        Spacer()
                    }
                    .padding()
                    .background(Color.purple)
                    .cornerRadius(15)
                    
                    //privacy
                    HStack{
                        Spacer()
                        Button(action:{}){
                            Text("Our Privacy Policy").bold().font(.callout).foregroundColor(.purple)
                        }
                        Spacer()
                    }.padding()
                    
                    HStack {
                        Text("Dont Have An Account?").bold().font(.callout).foregroundColor(.black)
                        Spacer()
                        Button(action:{}){
                            Text("Sign On").bold().font(.callout).foregroundColor(.purple)
                        }
                        
                    }.padding()
                    
                    
                }.padding(30)
                
                Spacer()
            }
        }
    }
}


struct IndicatorVuew : View {
    
    var body: some View {
        VStack {
            Indicator()
            Text("Plase wait...")
        }
    }
}

struct Indicator : UIViewRepresentable{
    func makeUIView(context: UIViewRepresentableContext<Indicator>) -> UIActivityIndicatorView {
        let indi = UIActivityIndicatorView(style: .large)
        indi.color = .red
        return indi
    }
    
    func updateUIView(_ uiView : UIActivityIndicatorView, context  : UIViewRepresentableContext<Indicator>){
        uiView.startAnimating()
    }
    
    
}
//custome shapes

struct CustomeShape : Shape {
    var corner : UIRectCorner
    var radii : CGFloat
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corner, cornerRadii: CGSize(width: radii, height: radii))
        return Path(path.cgPath)
    }
}

#Preview {
    ContentView().environmentObject(AuthUser())
}
