

import Foundation

var Array = [ "safwan", "khan", "alyan", "rashid"]

Array.append("zain")
Array.append("zaiy")
Array.append("shah")
Array.append("zain")

print(Array)



var score = [Int]()

score.append(100)
score.append(10)
score.append(110)
score.append(112)
score.append(10)

print(score[2])

var character = [ "safwan", "khan", "alyan", "rashid"]

print(character.count)

print(character.remove(at: 2))
print(character.count)
 
character.removeAll()
print(character.count)


var Names = [ "safwan", "khan", "alyan", "rashid"]

print(Names.contains("shayan"))

print(Names.sorted())

print(Names.reversed())


let  Array1: [String] = [ "safwan", "khan", "alyan", "rashid"]
print(Array1.count)

let uniqueName = Set(Array1)

print(uniqueName)
print(uniqueName.count)


