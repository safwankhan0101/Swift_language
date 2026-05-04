

import Foundation


func printSquare( of number: Int?){
    
    guard let number = number else {
        
        print("missing number")
        return
    }
    print("\(number) X \(number) is \(number * number) ")
}

printSquare(of: 5)


//:::::::::::::>> Nil coalescing <<::::::::::.

let captain = [
    "Enterprises": "safwan",
    "voyager": "Rashid",
    "Defiant": "Alyan"
]

let new = captain["Defiant", default: "not found"]

print(new)


let tvShows = ["Archer", "game of throne", "babylon"]

let new2 = tvShows.randomElement() ?? "none"

print(new2)


struct Book {
    
    let tittle: String
    let author: String?
    
}

let book = Book(tittle: "science", author: nil )
let author = book.author ?? "unknown"
print(author)


//:::::::::>> optional chaining <<:::::::::::::::

let names = [ "Arya","Bran","Robb","sansa"]

let chosen = names.randomElement()?.uppercased() ?? "no one"

print("Next in line : \(chosen) ")

struct Book2 {
    
    let tittle: String
    let author: String?
    
}
var book2: Book2? = nil

let author2 = book2?.author?.first?.uppercased() ?? "A"
print(author2)

//::::::::::::::>>  handle function failure with optionals <<::::::::::::::::


enum UserError: Error {
    
    case badId , networkFailed
}

func getUser(id: Int) throws -> String {
    
    throw UserError.networkFailed
}

if let user = try? getUser(id: 23) {
    
    print("user : \(user)")
}
let user = (try? getUser(id: 23)) ?? "not found"
print(user)


// :::::::::::::::>> checkpoint 9 <<:::::
func getRandomNumber(from numbers: [Int]?) -> Int
{ numbers?.randomElement() ?? Int.random(in: 1...100)
}
⁠
print(getRandomNumber(from: [5,10,20]))
