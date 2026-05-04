

import Foundation

var userName : String = " safwan"
var userIsPremium : Bool = false
var userIsNew : Bool = true
@MainActor
func getUserName() -> String {
   return userName
}
@MainActor
func UserIsPremium () -> Bool {
   return userIsPremium
}
@MainActor
func getUserInfo() -> (String, Bool) {
    let name = getUserName()
    let IsPremium =  UserIsPremium ()
    
    return ( name, IsPremium)
    
}
print(getUserInfo())

print(getUserName() )
