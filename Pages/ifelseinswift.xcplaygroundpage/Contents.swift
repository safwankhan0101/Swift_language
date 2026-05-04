import Foundation

import Foundation

var score : Int = 75

    if score >= 90 {
        
        print("Grade: A")
        
    } else if score >= 80 {
        
        print("Grade: B")
    } else if score >= 70 {
        
        print("Grade: C")
    } else if score >= 60 {
        
        print("Grade: D")
        
    } else {
        print("Grade: F")
    }

print(":::::::::::::::::::::::::::::::::::::::::\n")


let a = 10

let b = 20
let c = 30

if a > b && a > c {
    print("a is greater")
}
else if b > a && b > c {
    print(" b is greater ")
}
else if c > a && c > b {
    print(" c is greater ")
}

print(":::::::::::::::::::::::::::::::::::::::::\n")

let year : Int = 2024

if year % 400 == 0 || year % 100 != 0 && year % 4 == 0 {
    
    print(" leap year ")
    
}

print(":::::::::::::::::::::::::::::::::::::::::::\n")

//:::::::::::>> Rock Paper Scissors <<::::::::::::::

let userChoice : String = "Rock"

let computerChoice  : String = "paper"

if userChoice == computerChoice {
    print(" it´s a tie!")
}
else if (userChoice == "Rock" && computerChoice == "scissors") || (userChoice == "scissors" && computerChoice == "paper" ) || (userChoice == "paper" && computerChoice == "Rock") {
    
    print(" User wins!")
}else{
    print(" Computer wins!")
}

print(":::::::::::::::::::::::::::::::::::::::\n")

        

let number : Int = 10

if number % 2 == 0 {
    
    print(" Even number ")
}else{
    
    print(" Odd number ")
}

print(":::::::::::::::::::::::::::::::::::::::::\n")





