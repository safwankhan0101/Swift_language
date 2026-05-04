
import Foundation

// ::::::::::::> inherit classes <:::::::::

class Employee {
    
    let hour : Int
    let age : Int
    init(hour: Int , age: Int) {
        
        self.hour = hour
        self.age = age
    }
    func printSummery () {
        
        print(" I work for \(hour) hours  a day and my age is \(age)")
    }
}

class Developer : Employee {
    
    func work() {
        print(" I am writing code for \(hour)   hours and my age is \(age)")
    }
    override func printSummery () {
        
        print(" I am a Developer who work  \(hour) hours  a day and my age is \(age)")
    }
}
class Manager: Employee {
    
    func work() {
        print(" I am going to meeting for \(hour)  hours and my age is \(age)")
    }
}
let safwan = Manager(hour: 8 ,age: 21)
let alyan = Developer(hour: 10 ,age: 21)
safwan.work()
alyan.work()

let Rashid = Developer(hour: 8 ,age: 21)

Rashid.printSummery()

print("::::::::::::::::>::::::::::::>::::::::::::>::::::::::\n")


//::::::::::::>> ADD INitializer for class <<:::::::::::::

class vehicle {
    let iselectric : Bool
    
    init(iselectric : Bool)
    {
        self.iselectric = iselectric
    }
}
class car: vehicle {
    let convertible : Bool
    
    init(iselectric : Bool , convertible  : Bool)
    {
        self.convertible = convertible
        super.init(iselectric: iselectric)
    }
}

let BMW = car(iselectric: true, convertible: true)
print(BMW)

print("::::::::::::::::>:::::::::>:::::::::>:::::::::::::::>:\n")


//:::::::::::::>> COPY CLASSES <<::::::::::::::::::::::



class User {
    
    var username = "safwan"
    
    func copy() -> User {
        
        let user = User()
        user.username = username
        return user
        
    }
}

var user1 = User()

var user2 = user1.copy()

user2.username = "alyan"

print(user1.username)

print(user2.username)


print("::::::::::::::::>:::::::::>:::::::::>:::::::::::::::>:\n")


//:::::::::::::>> Deinitializers for a class <<::::::::::::::::::::::


class UserName {
    
    let Id: Int
    
    init(Id : Int) {
        
        self.Id = Id
        print("User \(Id) : I am Alive")
    }
    
   deinit {
        
    print("User \(Id) : I am dead")
       
    }
}
for i in 1...3 {
    
    let username =  UserName(Id: i)
    print("User \(username.Id) : I am control")
}

print("::::::::::::::::>:::::::::>:::::::::>:::::::::::::::>:\n")


//:::::::::::::>> checkpoint 7 <<::::::::::::::::::::::


class Animal {
    
  let legs : Int
    
    init(legs: Int) {
        self.legs = legs
    }
    
}
class Dog: Animal {
    
    func sound() {
        print("bark bark")
    }
    
}
class corgi: Dog {
    
   override func sound() {
        print("bark bark")
    }
    
}
class poodle: Dog {
    
   override func sound() {
        print("yip yip")
    }
    
}
class Cat : Animal {
    let isTame : Bool
    
    init(legs: Int , isTame: Bool) {
        
        self.isTame = isTame
       super.init(legs: legs)
    }
   
    func speak() {
        print("meow meow")
    }
    
}

let mycorgi = corgi(legs: 4)
mycorgi.sound()


let mycat = Cat(legs: 4, isTame: true)

mycat.speak()






