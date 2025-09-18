//
//  AddExpenseScreen.swift
//  Review
//
//  Created by mac on 18/09/25.
//

import SwiftUI

struct AddExpenseScreen :View {
    @State var amount : String = ""
    @State var selectedCategory : String = ""
    @State var description : String = ""
    @State private  var selectedDate = Date()
    var body: some View {
        VStack(){
            Text("Xarajat qo'shish")
            
            TextField("45.000 so'm", text: $amount)
                .multilineTextAlignment(.center)
                .fontWeight(.bold)
                .keyboardType(.numberPad)
                .foregroundColor(Color.black)
                .frame(height: 50)
            
            Text ("Kategoriyalar")
                .multilineTextAlignment(.leading)
              
            HStack{
                CategoryCard(imgage: "flag", title: "Ovqat" ,isSelected : selectedCategory == "Ovqat"  ).onTapGesture {
                    selectedCategory = "Ovqat"
                }
                CategoryCard(imgage: "flag", title: "Transport" ,isSelected : selectedCategory == "Transport"  ).onTapGesture {
                    selectedCategory = "Transport"
                }
                
                CategoryCard(imgage: "flag", title: "Uy-joy" ,isSelected : selectedCategory == "Uy-joy"  ).onTapGesture {
                
                    selectedCategory = "Uy-joy"
                }
                
                
               

            }
            HStack{
                CategoryCard(imgage: "flag", title: "Xarid" ,isSelected : selectedCategory == "Xarid"  ).onTapGesture {
                    selectedCategory = "Xarid"
                }
                CategoryCard(imgage: "flag", title: "Sayohat" ,isSelected : selectedCategory == "Sayohat"  ).onTapGesture {
                    selectedCategory = "Sayohat"
                }
                CategoryCard(imgage: "flag", title: "Ta'lim" ,isSelected : selectedCategory == "Ta'lim"  ).onTapGesture {
                    selectedCategory = "Ta'lim"
                }
            }
            
            TextField("Harajat haqida izoh....", text: $description)
                .padding(16)
                .frame(maxWidth: .infinity, minHeight : 50)

                .font(.system(size: 18,weight: .medium))
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke( Color(hex: 0x5267c3), lineWidth: 2)
                )
            
                    HStack {
                           DatePicker(
                               "",
                               selection: $selectedDate,
                               displayedComponents: [.date]
                            
                           )
                           .labelsHidden()
                           .datePickerStyle(.compact)

                           
                       }
                       .padding(12)
                       .frame(maxWidth: .infinity, alignment: .leading)
                       .overlay(
                           RoundedRectangle(cornerRadius: 8)
                               .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                       )
            
            
            
            Button(action: {
            }) {
                Text("Login")
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(hex: 0x0667fe9))
                    .cornerRadius(8)
            }
                   }
        .padding()
                        
                    
                    
                    

            Spacer()
            
            
        }
    }



struct CategoryCard : View {
    let imgage : String
    let title :String
    let isSelected :Bool
    var body: some View {
        VStack{
            Image(systemName: imgage)
            Text(title)
                .foregroundStyle(Color.black).frame(height: 24)
            
        }
        .frame(width: 80,height: 80)
         .padding(16)
         .background(isSelected ? Color(hex : 0xf0f4ff): Color.white)
         .overlay(RoundedRectangle(cornerRadius: 16).stroke(isSelected ? Color(hex: 0x667fe9) :Color.gray.opacity(0.4),lineWidth: 3))
         .cornerRadius(16)
         .shadow(radius: 3)
         .padding(4)
        
        
        
    }
}

#Preview {
    AddExpenseScreen()
}
