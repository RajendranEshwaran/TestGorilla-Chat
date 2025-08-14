//
//  ContentView.swift
//  TestGorilla
//
//  Created by Rajendran Eshwaran on 8/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    var body: some View {
        ZStack {
           
            TabView {
                HomeView()
                    .tabItem {
                        Image(systemName: "house.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                        
                        Text("Home")
                            .fontWeight(.semibold)
                            .font(.system(size: 15))
                    }
                
                ChatView()
                    .tabItem{
                        Image(systemName: "phone.fill.badge.checkmark")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                        
                        Text("Home")
                            .fontWeight(.semibold)
                            .font(.system(size: 15))
                    }
            }.tint(.BG)
        }
    }
}

#Preview {
    ContentView()
}

struct HomeView: View {
    @State private var buttonTapped = false
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.gray, Color.BG], startPoint: .top, endPoint: .bottom)
            
            
            VStack {
                Image("chat2")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: UIScreen.main.bounds.height/2)
                    .opacity(0.6)
                Text("Chat to our team").font(.system(size: 40).bold())
                    .foregroundColor(.white).opacity(1)
                HStack {
                    /* Button with Symbols */
                    
                    Button(action: {
                        buttonTapped.toggle()
                    }) {
                        Image(systemName: "checkmark.message.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 26, height: 26)
                        Text("Chat us")
                            .font(.system(size: 25))
                    }
                    .frame(width: 160, height: 80)
                    .background(buttonTapped ? .brown : .BG)
                    .foregroundColor(.white)
                    .cornerRadius(40)
                    .padding(.trailing, 30)
                    Menu {
                        Button("Option 1") {
                            print("Option 1 selected")
                        }
                        Button("Option 2") {
                            print("Option 2 selected")
                        }
                        Button("Option 3") {
                            print("Option 3 selected")
                        }
                    } label: {
                        HStack {
                            Image(systemName: "phone.fill.badge.checkmark")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 26, height: 26)
                            Text("Call us")
                                .font(.system(size: 25))
                            Image(systemName: "chevron.down")
                        }
                        .frame(width: 160, height: 80)
                        .background(.BG)
                        .foregroundColor(.white)
                        .cornerRadius(40)
                    }
                    
                }
                
                Button(action: {}, label: {
                    
                    Image(systemName: "link")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 30, height: 30)
                        .foregroundColor(.BG)
                        .padding(.horizontal,20)
                    Text("Get a demo")
                        .font(.system(size: 25, weight: .regular))
                        .padding(.horizontal)
                        .foregroundColor(.black)
                    Spacer()
                    Image(systemName: "arrow.up.forward.app")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 30, height: 30)
                        .foregroundColor(.gray)
                        .padding(.horizontal,20)
                })
                .frame(maxWidth: .infinity, maxHeight: 80)
                .background(.white)
                .foregroundColor(.white)
                .cornerRadius(40)
                .padding()
                
                Button(action: {}, label: {
                    
                    Image(systemName: "link")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 30, height: 30)
                        .foregroundColor(.BG)
                        .padding(.horizontal,10)
                    Text("Help taking an assessment")
                        .font(.system(size: 20, weight: .regular))
                        .foregroundColor(.black)
                    Spacer()
                    Image(systemName: "arrow.up.forward.app")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 30, height: 30)
                        .foregroundColor(.gray)
                        .padding(.horizontal,10)
                })
                .frame(maxWidth: .infinity, maxHeight: 80)
                .background(.white)
                .foregroundColor(.white)
                .cornerRadius(40)
                .padding()
            }
            //.padding(.top, 330)
            
        }.edgesIgnoringSafeArea(.top)
    }
}


struct ChatView: View {
    @State private var showingSheet = true
    @State private var sheetSize: Float = 900
    var body: some View {
        
        NavigationStack {
            Text("Test Gorilla")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button(action: {}, label: {
                            Image(systemName: "chevron.backward")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .foregroundColor(.white)
                                .fontWeight(.heavy)
                        })
                    }
                    ToolbarItem(placement: .topBarTrailing, content: {
                        Button(action: {}, label: {
                            Image(systemName: "x.circle")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .foregroundColor(.white)
                                .fontWeight(.heavy)
                        })
                    })
                    
                    ToolbarItem(placement: .principal, content: {
                        Text("Your conversations").font(.system(size: 25, weight: .semibold, design: .default)).foregroundColor(.white)
                    })
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbarBackground(Color.BG, for: .navigationBar)
        }
        .sheet(isPresented: $showingSheet, onDismiss: {
            showingSheet = false
        }) {
            SheetView(sheetSize: $sheetSize)
                .presentationCornerRadius(50)
                .presentationDetents([.height(900), .fraction(0.9), .large])
                .presentationContentInteraction(.resizes)
        }
    }
}

struct SheetView: View {
    @State private var chats = ChatModel.chatMessages
    @Binding var sheetSize: Float
        var body: some View {
            VStack{
                List(chats, id: \.self) { chat in
                    Spacer()
                    VStack(alignment: .center) {
                        if chat.isEmpty {
                            Text("No conversations")
                                .font(.system(size: 30, weight: .bold))
                                .padding()
                            Text("Once you send a message, your conversation will show up here")
                                .frame(width: 300)
                                .lineLimit(2)
                                .multilineTextAlignment(.center)
                                .font(.system(size: 20, weight: .regular))
                                .foregroundStyle(.gray)
                        } else {
                            Text(chat)
                        }
                        
                       
                        Button(action: {
                            sheetSize = 400
                        }, label: {
                            HStack {
                                Text("Send us a message")
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundStyle(.white)
                                    .padding(.horizontal)
                                Image(systemName: "paperplane.fill")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 30, height: 30)
                                    .foregroundStyle(.white)
                                    .padding(.horizontal)
                            }
                        }).frame(width: 350, height: 80)
                            .background(.BG)
                            .cornerRadius(40)
                            .padding(.horizontal)
                            .padding()
                    }
                }
                
            }
        }
    }
