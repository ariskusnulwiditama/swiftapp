import XCTest

class Person {
    var name: String
    var age: Int

    init(nameParam: String, ageParam: Int) {
        self.name = nameParam
        self.age = ageParam
    }
}

struct BankAccount {
   private var balance: Double = 0.0
   mutating func deposit(_ amount: Double) {
        balance += amount
   }

   mutating func withdraw(_ amount: Double) {
    if amount <= balance {
        balance -= amount
    } else {
        print("saldo tidak cukup")
    }
   }

   func getBalance() -> Double {
    return balance
   }
}

final class ObjectTests: XCTestCase {
    func testPersonInitialization() {
        let person = Person(nameParam: "Alice", ageParam: 30)
        XCTAssertEqual(person.name, "Alice")
        XCTAssertEqual(person.age, 30)
        person.age = 31
        XCTAssertEqual(person.age, 31)
        
    }

    func testBankAccountOperations() {
        let account = BankAccount()
        var mutableAccount = account
        mutableAccount.deposit(100.0)
        XCTAssertEqual(mutableAccount.getBalance(), 100.0)
        mutableAccount.withdraw(30.0)
        XCTAssertEqual(mutableAccount.getBalance(), 70.0)
        mutableAccount.withdraw(100.0) // saldo tidak cukup
        XCTAssertEqual(mutableAccount.getBalance(), 70.0)
    }
}