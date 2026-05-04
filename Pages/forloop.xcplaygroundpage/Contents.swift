
import Foundation

for i in 1...100 {
    
    if i.isMultiple(of: 3)  {
        
        print("Fizz")
        
    }
 
    if i.isMultiple(of: 3) && i.isMultiple(of: 5) {
        
        print("fizzBuzz")
    }
    else {
        print("other number")
    }
    print(i)
}



let Array = [1,2,3,4,5]

for i in Array {
    if i == 3 {
        
        continue
    }
    print("i is = \(i)\n")
}


let Array2 = [1,3,5,7,9,11]

for i in Array {
    if i == 7 {
        
       break
    }
    print(i)
}

let number = 5
var result = 1
for i in 1...number {
    
    result *= i
}
print("the factorial of \(number) is = \(result)")


var number2 = 0

while number2 <= 10 {
    
    if number2 % 2 == 0 {
        print(" the number is Even")
    }else {
        print("the  number is odd ")
    }
    number2 += 1
}
