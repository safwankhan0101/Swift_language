

import Foundation

var singer = [ "atif aslam","singer","karachi"]

print("name:\(singer[0])")
print("job:\(singer[1])")
print("location:\(singer[2])")

let employee = ["name": "atif aslam","job":"singer","location": " karachi"]

print(employee["name", default: "unkonown"])
print(employee["job" ,default: "unkonown"])
print(employee["location", default: "unkonown"])


let hasGraduated = [ "eric": false, "safwan": true, "rashid": true]
print(hasGraduated["eric"])
print(hasGraduated["safwan"])
print(hasGraduated["rashid"])


let olympics = [ 2012: " london", 2016: "Rio d janeiro", 2021: "tokoyo"]


print(olympics[2012, default: "unknown"])



// use set for fast data lookup

let actors = Set(["safwan", "rashid", "alyan", "shayan"])

print(actors)


var actor = Set<String> ()

actor.insert("tom cruise")
actor.insert("tom")
actor.insert("safwan")
actor.insert("alyan")

print(actor.sorted())

