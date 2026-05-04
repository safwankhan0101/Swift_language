

import Foundation

// function without param
func myFirstFunction() {
    
    print(" My name is Safwan khan")
    
}
myFirstFunction()

print("::::::::::::::::::::::::::::::::::::\n")

// function with param
func mySecondFunction(name: String) {
    
    print("welcome : \(name)")
}
 mySecondFunction(name: "safwan")

print("::::::::::::::::::::::::::::::::::::\n")

// function with return type
func greetingMessage(name : String) -> String {
    
    return "welcome : \(name)"
}
let welcomeMessage = greetingMessage(name: "safwan khan")

print(welcomeMessage)


print("::::::::::::::::::::::::::::::::::::\n")

// function with multiple return type

func minMax( array : [Int]) -> (Int , Int)? {
    
    guard !array.isEmpty else {
        return nil
    }
    let minElement = array.min()
    let maxElement = array.max()
    
    return (minElement!, maxElement!)
}
if let (min,max) = minMax(array:[ 1,2,3,4]) {
    
    print("\(min) and \(max)")
}

print("::::::::::::::::::::::::::::::::::::\n")

// function with implicit return type

func greetingMessage2(name : String) -> String {
    
    "welcome : \(name)"
}
print(greetingMessage(name: "safwan khan"))

print("::::::::::::::::::::::::::::::::::::\n")

 // function with argument label

func greet( _ name : String , from place : String) {
    
    print(" welcome \(name) is from \(place)")
}
greet( "safwan khan", from: "Bannu")

print("::::::::::::::::::::::::::::::::::::\n")

// function with default param

func serveCoffee( number : Int = 1){
    
    print("serve \(number) cup of coffee")
    
}
serveCoffee( number : 4)

// function passing an argument
func addTwoInt(a : Int , b: Int) -> Int {
    a + b
}
print(addTwoInt(a: 1, b: 3))
      
func multiplyTwoInt(a : Int , b: Int) -> Int {
    a * b
}
print(multiplyTwoInt(a: 4, b: 3))

func mathFunction(function: (Int, Int) -> Int, a: Int , b: Int) -> Int {
    
    function(a , b)
    
}
print(mathFunction(function: addTwoInt, a: 5, b: 6))
print(mathFunction(function: multiplyTwoInt, a: 5, b: 6))


// returning other function from a function
// nested function

func chooseStepFunction(backward: Bool )  -> (Int) -> Int {
    
    func stepForward(_ number: Int ) -> Int {
        number + 1
    }
    func stepBackward(_ number: Int ) -> Int {
        number - 1
    }
    return backward ? stepBackward: stepForward
}
var currentValue = -5
let moveNearToZero = chooseStepFunction(backward: currentValue > 0)
print(currentValue)

while currentValue != 0 {
    currentValue = moveNearToZero(currentValue)
}
print(currentValue)


func numberTables(number: Int)
{
    
    for i in 1...12 {
        print(" \(i) * \(number) is = \(i * number)")
    }
}
numberTables(number: 5)



func numberTables2(number: Int, end: Int)
{
    
    for i in 1...end {
        print(" \(i) * \(number) is = \(i * number)")
    }
}
numberTables2(number: 5, end: 10)

print("::::::::::::::::::::::::::::::::::::\n")

func rollDice() -> Int {
    
    return Int.random(in: 1...6)
}

let result = rollDice()

print(result)

print("::::::::::::::::::::::::::::::::::::\n")

func pythagorus(a: Double , b: Double) -> Double {
    
    let input =  a * a + b * b
    
    let c = sqrt(input)
    
    return c
}
print(pythagorus(a: 3, b: 4))

print("::::::::::::::::::::::::::::::::::::\n")

enum passwordError: Error {
    
    case short , obvious
    
}

func showPassword(_ password: String) throws -> String {
    if password.count < 5 {
        
        throw passwordError.short
    }
    if password == "12345" {
        throw passwordError.obvious
    }
    if password.count < 7 {
        return "Ok"
    }else if password.count < 10  {
        
        return "good"
    }else{
        return "excelence"
    }
}

let string  = "12345"

do {
    
    let result = try showPassword( string)
    
    print("password rating : \(result)")
} catch {
    
    print("there are error in occur")
}



func number(number: Int) -> Int {

   return number * number
}

print(number(number: 5))


enum rootError: Error {
    case outofBonds, noRoot
}

func integerSqaureRoot( of number: Int ) throws  -> Int {
    
    if number < 1 || number > 10_000 {
        throw rootError.outofBonds
    }
    for i in 1...number {
        if i * i == number {
            
            return i
        }
    }
    throw rootError.noRoot
}

do {
    let root = try integerSqaureRoot(of: -4)
    print("square root is \(root)")
}catch {
    
    rootError.outofBonds
    print(" number is out of range or bonds")
} catch {
    rootError.noRoot
    print(" no integer square root found ")
}

