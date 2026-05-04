import Foundation



protocol Vehicle {
    
    func estimateTime(for distance: Int) -> Int
    
    func travel(distance: Int)
    
}

struct Car : Vehicle {
    func estimateTime(for distance: Int) -> Int {
        distance / 50
    }
    
    func travel(distance: Int) {
        print("I am driving \(distance) km")
    }
    func openSunRoof () {
        
        print("it's a nice day")
    }
}
func commute(distance : Int, using vehicle: Car) {
    if vehicle.estimateTime(for: distance) > 100 {
        
        print(" it is too slow")
    }else
    {
        vehicle.travel(distance: distance)
    }
}

let car = Car()
commute(distance: 100, using: car)


print("::::::::::::::>:::::::::>::::::::::::>::::::::::::>")

//:::::::::::::::>> opaque return type <<::::::::::::::::::::


func getRandomNumber() -> some Equatable {
    
    Int.random(in: 1...6)
    
}
func getRandomBool() -> some Equatable {
    Bool.random()
    
}

//:::::::::::::::>> Extensions <<::::::::::::::::::::

var quote = "  i am doing software engineering  "

let trimmed = quote.trimmingCharacters(in: .whitespacesAndNewlines)

func trim (_ String : String) -> String {
    String.trimmingCharacters(in: .whitespacesAndNewlines)
}

 let trimmed2 = trim(quote)

print(trim(quote))


print("::::::::::::::>:::::::::>::::::::::::>::::::::::::>")

var quote2 = "  i am doing software engineering  "

let trimmed3 = quote.trimmingCharacters(in: .whitespacesAndNewlines)


extension String {
    func trimmed() -> String {
        self.trimmingCharacters(in: .whitespacesAndNewlines)

    }
    var lines: [String] {
        self.components(separatedBy: .newlines)
    }
}
 let trimmed5 = trim(quote)

print(trim(quote))

let lyrics = """
i am doing software engineering 
from ustb and i recently work in 
ios development and also going to 
gym to fit my phisque 
"""

print(lyrics.lines.count)


print("::::::::::::::>:::::::::>::::::::::::>::::::::::::>")

//:::::::::::::::>> create and use protocol Extensions <<::::::::::::::::::

extension Array {
    var isNotEmpty: Bool {
        isEmpty == false
    }
}

let guests = ["safwan","alyan","rashid"]

if guests.isNotEmpty {
    
    print("Guests count : \(guests.count)")
}


protocol person {
    
    var name : String {get}
    
    func sayHello()
}
extension person{
    func sayHello() {
        
        print("Hi ; i am \(name)")
    }
}

struct Employee : person {
    let name : String
    
}
let safwan = Employee(name: "safwan")

safwan.sayHello()


//:::::::::::::::>> checkpoint 8 <<:::::::::
protocol Building {
    var rooms: Int { get }
    var cost: Int { get }
    var agent: String { get }
    
    func salesSummary()
}

struct House: Building {
    var rooms: Int
    var cost: Int
    var agent: String
    
    func salesSummary() {
        print("House with \(rooms) rooms sold by \(agent) for cost).")
    }
}
        struct Office: Building {
    let rooms: Int
    let cost: Int
    let agent: String
    
        func salesSummary(){
        print("Office with rooms) rooms sold by agent) for\(cost).")
    }
}


// Example usage:
let myHouse = House(rooms: 4, cost: 250000, agent: "Jane Realty")
let myOffice = Office(rooms: 10, cost: 750000, agent: "City Brokers")

myHouse.salesSummary()
myOffice.salesSummary()
