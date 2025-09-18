//
//  MainScreen.swift
//  Review
//
//  Created by mac on 17/09/25.
//
import SwiftUI

struct MainScreen :  View {
    var body :  some View {
        VStack{
            VStack(alignment: .leading,spacing: 8){
                Text("Salom Umida")
                    .font(.title)
                    .fontWeight(.bold)
                Text("Bugun, 17 Sep 2025")
                    .foregroundColor(Color.gray)
            }.padding(16)
            .frame(maxWidth: .infinity,alignment: .leading)
            .background(Color.white)
            
            VStack(alignment: .leading,spacing:16){
                Text("Umumiy banals")
                    .fontWeight(.bold)
                    .foregroundStyle(Color.white)
                Text("2.350.000 so'm")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(Color.white)
                Text("Xarajat: -230.550 so'm")
                    .foregroundStyle(Color.white)
            }.padding(16).frame(maxWidth: .infinity,alignment: .leading)
                .background(LinearGradient(colors: [Color(hex :0x6875e0),Color(hex: 0x754da4)], startPoint: .top, endPoint: .bottomTrailing))
            .cornerRadius(16)
            .padding(8)
            
            
            HStack{
                Items(image: "plus", title: "Qo'shish",onTap: {
                    print("Birinchi bosildi")

                })
                Items(image: "minus", title: "Qo'shish", onTap: {
                    print("Ikkinchi bosildi")

                })
                Items(image: "flag", title: "Qo'shish",onTap: {
                    print("Uchinchi bosildi")

                })
              
    
            }
            ExpensesItem(title: "Ovqatlanish", amount: "300", date: "31. 03.2005", imgUrl: "flag")
            
    
            Spacer()
            
            
        }
        .background(Color(hex:0xf9fafe))
        
    }
}
struct ExpensesItem : View {
    let title :  String
    let amount : String
    let date : String
    let imgUrl : String
    
    var body : some View {
        HStack{
            Circle().fill(
                Color.white
            ).frame(width:60, height: 60)
            .overlay(Image(systemName: imgUrl)
                .foregroundStyle(Color.blue)
                .font(.system(size: 28)) )

            
            VStack{
                Text(title)
                    .foregroundColor(Color.blue)
                Text(date)
                    .foregroundColor(Color.blue)
            }
            Spacer()
             Text ("- \(amount)")
                .foregroundStyle(Color.red)
                .font(.title)
        }
        .padding(8)

        .frame(width: .infinity)
        .background(Color.white)
        
        .cornerRadius(12)
        .shadow(radius: 4)
        .padding(16)

    }
       
}
struct Items :View {
    let image :String
    let title :String
    let onTap: ()->Void
    var body: some View {
        VStack{
            Circle()
                .fill(Color.white)
                .frame(width : 60, height: 60)
                .overlay(Image(systemName: image)
                    .foregroundStyle(Color.blue)
                    .font(.system(size: 28)) )
            
            Text(title)
                .font(.headline)
                .foregroundStyle(Color.black)
            
            
        }
        .padding()
              .background(Color.white)
              .cornerRadius(12)
              .shadow(radius: 4)
              .onTapGesture {onTap()}
    }
}
#Preview {
    MainScreen()
}
