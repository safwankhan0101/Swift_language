

import Foundation

struct carModel2 {
    let brand :CardBrandOption
    let model : String
}
struct carBrand {
    
    let title : String
}
enum CardBrandOption {
    
    case lamborgini
    case toyota
}

var car4 = carModel2(brand: .lamborgini, model: "huracan")
var car5 = carModel2(brand: .lamborgini, model: "Adventure")
var car6 = carModel2(brand: .toyota, model: "M5")
print(car4)
print(car5)
print(car6)



enum  weekDay {
    
    case monday
    case tuesday
    case wednesday
    case thursday
    case friday
    
}
var day = weekDay.monday

day = .friday
print(day)
