

import Foundation


struct person {
    
    var name : String
    
    var age : Int
     
   
 
}
let p1 = person(name: "safwan" , age: 21)

let p2 = person(name: "khan" , age: 21)

print(" hello my name is \(p1.name) and i am  age is \(p1.age)")

print(" hello my name is \(p2.name) and i am  age is \(p2.age)")



print(":::::::::::::::::::::::::::::::::::::::::...˜\n")


struct bankAccount {
    
    var balance : Double
    
   mutating func deposit (amount : Double) {
        
        balance += amount
    }
    mutating func withDraw ( amount : Double)
    {
        if amount <= balance {
            
            balance -= amount
        }else{
            
            print("insuficient balance")
        }
    }
}

var account = bankAccount(balance : 100)
account.deposit(amount: 10)
account.withDraw(amount: 100)

print("your balance is \(account.balance)")

print(":::::::::::::::::::::::::::::::::::::::::...˜\n")

struct carModel {
    let brand : String
    let model : String
}

var car1 = carModel( brand : "lamborgini", model : "huracan")
var car2 = carModel( brand : "lamborgini", model : "adventure")
var car3 = carModel( brand : "toyota", model : "M5")
print(car1)
print(car2)
print(car3)


print(":::::::::::::::::::::::::::::::::::::::::...˜\n")

struct carModel2 {
    let brand : carBrand
    let model : String
}
struct carBrand {
    
    let title : String
}

var car4 = carModel2(brand: carBrand(title: "lamborgini"), model: "huracan")
var car5 = carModel2(brand: carBrand(title: "lamborgini"), model: "adventure")
var car6 = carModel2(brand: carBrand(title: "lamborgini"), model: "m5")
print(car4)
print(car5)
print(car6)



struct  Album {
    let title : String
    
    let artist : String
    let age : Int
    
    func play() {
        
        print("\(title) (\(artist) by \(age)")
    }
}

let red = Album(title: "red", artist: "tazlor swift ", age: 21)
let wing = Album(title: "wings", artist: "bts ", age: 22)


print(red.title)
print(wing.artist)

red.play()
wing.play()


struct Employee {
    
    let name :String
    var vacationAllocated = 14
    
    var vacationTaken = 0
    
    var vacationRemaining : Int {
        
        get {
            vacationAllocated - vacationTaken
        }
        set {
            vacationAllocated = vacationTaken + newValue
        }
    }
}

var safwan = Employee(name: "safwan" , vacationAllocated: 60)

safwan.vacationTaken += 4
safwan.vacationRemaining = 5

print(safwan.vacationAllocated)


struct Game {
    
    var score =  0 {
        didSet {
            print("score is now \(score)")
        }
    }
}

var game = Game()

game.score += 10
game.score -= 10
game.score += 3


struct App {
    var contacts = [String]() {
        
       willSet {
            
            print("there are now \(contacts)")
            print("old value was \(newValue)")
        }
        didSet{
            print("there are now \(contacts.count) contacts")
            print("old value was \(oldValue)")
        }
    }
}
var app = App()

app.contacts.append("safwan S")
app.contacts.append("rashid R")
app.contacts.append("Alyan A")



// custom initializers

struct Player {
    let name : String
    
    let age : Int
    
    init(name: String) {
        
        self.name = name
        
       age = Int.random(in: 1...30)
    }
}

let  player = Player(name: "safwan")
print("\(player.age) and \(player.name)")


//::::::> access to internal data using access control ::::::

struct bankAccount2 {
    
  private(set)  var funds = 0
    
   
        
       mutating func deposit2 (amount2 : Int) {
            
           funds += Int(amount2)
        }
        mutating func withDraw2 ( amount2 : Int) -> Bool
        {
            if amount2 <= funds {
                
                funds -= Int(amount2)
                return true
            }else{
                
                return false
            }
        }
    }
    var account2 = bankAccount2()
account2.deposit2(amount2: 100)

let success = account2.withDraw2(amount2: 200)

if success {
    
    print("withdraw money successfully")
}else{
    
    print(" failed to get the money ")
}

struct School {
    
    @MainActor static var studentCount = 0
     
    @MainActor static func add(student: String ) {
        
        print("\(student) joined line school ")
        studentCount += 1
    }
}

School.add(student: "safwan")

print(School.studentCount)

// :::::::::::>> checkpoint 6

struct Car {
    let model: String
    
    let seats: Int
    
    private(set)
    
   var currentGear = 1
    
    mutating func gearUp (){
        if currentGear < 10
        {
            currentGear += 1
            
        }else{
            print("car have already at high speed")
        }
    }
    mutating func gearDown(){
        if currentGear > 1
        {
            currentGear -= 1
            
        }else{
            print("car have already at low speed")
        }
    }
}
var car = Car(model: "lambo", seats: 2)

print("Gear is now \(car.currentGear)")

car.gearDown()
print("Gear is now \(car.currentGear)")
