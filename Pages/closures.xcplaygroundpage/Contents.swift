

import Foundation


let sayHello = { (name: String) -> String in
    
    "hi \(name)! "
}

print(sayHello("safwan"))

let team = ["safwan", "rashid","alyan","tasha","shayan"]

let sortedTeam = team.sorted()

print(team.sorted())


let captainFirstTeam = team.sorted (by: { (name1: String, name2: String ) -> Bool in
    if name1 == "rashid" {
        return true
    }else if name2 == "rashid"{
        return false
    }
    
    return name1 < name2
})
print(captainFirstTeam)

print("::::::::::::::::::::::::::::::::::::::\n")

let team2 = ["safwan", "rashid","alyan","tasha","shayan"]

let captainFirstTeam2 = team.sorted {
    if $0 == "rashid" {
        return true
    }else if $1 == "rashid"{
        return false
    }
    
    return $0 < $1
}

let reverseTeam2 = team2.sorted { $0 > $1 }

print(reverseTeam2)


let sOnly = team2.filter { $0.hasPrefix("s")}
 print(sOnly)

let upperCasedTeam = team2.map { $0.uppercased()}
 print(upperCasedTeam)


let luckyNumber = [7,4,38,21,16,15,12,33,31,49]

let evenNumber = luckyNumber.filter { $0 % 2 != 0}

print(evenNumber)

let arranges = luckyNumber.sorted()

print(arranges)

let change = luckyNumber.map { String($0)}

print(change)









    
