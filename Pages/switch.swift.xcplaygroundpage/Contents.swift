

import Foundation



enum weather {
    case sunny
    
    case cloudy
    
    case rainy
    
    case snowy
    
}

let day = weather.sunny

switch day {
    
case .sunny:
    print("today is sunny day")
    
case .cloudy:
    print("today is cloudy")
    
case .rainy:
    print("it's rainy day")
    
case .snowy:
    print("snowy day ")
    
default:
    print("nothing day")
}

print(":::::::::::::::::::::::::::::::::::::::::::::::\n")

enum calculator {
    
    case addition
    
    case subtraction
    
    case multiplication
    
    case  division
}
    

let number1 = 10
    
let number2 = 10


var calc = calculator.multiplication

   let oper = "+"
    
    switch calc {
        
    case  .addition:
        print( Double(number1 + number2))
   
    case .subtraction:
      print(Double(number1 - number2))
        
    case .multiplication:
  print( Double(number1 * number2))
        
    case .division:
        print(Double(number1 / number2))
        
    default:
        print("invliad opertor")
    }


print(":::::::::::::::::::::::::::::::::::::::::::::::\n")


let age = 18

print((age >= 18 ) ? "eligible for vote" : "not eligible for vote")
    



