//
//  AppDelegate.swift
//  TestApp
//
//  Created by Zain Ali on 11/05/24.
//

import UIKit
import CoreData

@main
class AppDelegate: UIResponder, UIApplicationDelegate {


    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        
//        let decimal = getDecimalFromBits(bits: [1,0,0,1,1,1])
//        print("decimal: \(decimal)")
//        let bits = getBitsFromDecimal(number: -decimal)
//        print("bits: \(bits)")
//        print(stringReduction(str: "cccc"))
        
//        let s = "fname:John,lname:doe,mname:dunno,city:Florida"
//        let sd = dict(u.split(":") for u in s.split(","))
        
//        sumRepeatedKeyValues(strArr: ["A:1", "B:2", "C:3", "A:3", "B:-4", "D:0"])
        
//        let arr:[Int] = [55, 77, 52, 61, 39, 6, 25, 60, 49, 47]
//        let n = arr.count
//        let target = 10
     
//        print(minAdjustmentCost(A: arr, n: n, target: target))
        
//        print(logDumpGetUnique())
        
        print(raiseNumberPower())
        
        return true
    }
    
    func reverseArray()
    {
        var array = [1,2,3,4,5]
        
        var left  = 0
        var right = array.count - 1
        
        while left < right
        {
            let temp = array[left]
            array[left] = array[right]
            array[right] = temp
            left += 1
            right -= 1
        }
        print(array)
    }
    
    func minNumberArray()
    {
        var array = [1,2,3,4,5]
        var minNumber = array[0]
        for num in array
        {
            if num < minNumber
            {
                minNumber = num
            }
        }
        print(minNumber)
    }
    
    func countCharacter()
    {
        var string = "Zainnnn Ali"
        var count = 0
        var ch:Character = "n"
        for char in string
        {
            if char == ch
            {
                count += 1
            }
        }
        print(count)
    }
    
    func maxNumberArray()
    {
        var array = [1,2,3,4,5]
        var maxNumber = array[0]
        for num in array
        {
            if num > maxNumber
            {
                maxNumber = num
            }
        }
        print(maxNumber)
    }
    
    func raiseNumberPower()
    {
        let base = 2
        let exponent = 3
        var result = 1
        for _ in 0..<exponent
        {
            result *= base
        }
        print(result)
    }
    
    func logDumpGetUnique() -> String {
        
        /*let log_dump = "
         name=John Trust, username=john3, email=john3@gmail.com, id=434453;
         name=Hannah Smith, username=hsmith, email=hsm@test.com, id=23312;
         name=Hannah Smith, username=hsmith, id=3223423, email=hsm@test.com;
         name=Robert M, username=rm44, id=222342, email=rm@me.com;
         name=Robert M, username=rm4411, id=5535, email=rm@me.com;
         name=Susan Vee, username=sv55, id=443432, email=susanv123@me.com;
         name=Robert Nick, username=rnick33, id=23432, email=rnick@gmail.com;
         name=Robert Nick II, username=rnickTemp34, id=23432, email=rnick@gmail.com;
         name=Susan Vee, username=sv55, id=443432, email=susanv123@me.com;"*/

        let log_dump = "name=John Trust, username=john3, email=john3@gmail.com, id=434453; name=Hannah Smith, username=hsmith, email=hsm@test.com, id=23312; name=Hannah Smith, username=hsmith, id=3223423, email=hsm@test.com; name=Robert M, username=rm44, id=222342, email=rm@me.com; name=Robert M, username=rm4411, id=5535, email=rm@me.com; name=Susan Vee, username=sv55, id=443432, email=susanv123@me.com; name=Robert Nick, username=rnick33, id=23432, email=rnick@gmail.com; name=Robert Nick II, username=rnickTemp34, id=23432, email=rnick@gmail.com; name=Susan Vee, username=sv55, id=443432, email=susanv123@me.com;"
        var finalLogDump = ""
        let strObjects = log_dump.components(separatedBy: ";")
        
        for obj in strObjects
        {
            let fields = obj.components(separatedBy: ",")
            var count = 1
            
            var singleObjStr = ""
            for field in fields
            {
                let str: String = field.trimmingCharacters(in: .whitespaces)
                if !str.starts(with: "id")
                {
                    if count < fields.count
                    {
                        singleObjStr.append("\(str),")
                    }
                    else
                    {
                        singleObjStr.append("\(str)")
                    }
                }
                
                if str.starts(with: "username") && finalLogDump.contains(str)
                {
                    singleObjStr = ""
                    break
                }
                
                count += 1
            }
            
            if !singleObjStr.isEmpty
            {
                finalLogDump.append("\(singleObjStr);\n")
            }
        }
        return finalLogDump
    }
    
    func minAdjustmentCost(A: [Int], n:Int, target:Int)
    {
        let M = 100
        var dp:[[Int]] = [[Int]]()
        
        for _ in 0..<n
        {
            var array = [Int]()
            for _ in 0...M
            {
                array.append(0)
            }
            dp.append(array)
        }
     
        for j in 0...M
        {
            dp[0][j] = abs(j - A[0])
        }
        for i in 0..<n
        {
            for j in 0...M
            {
                dp[i][j] = Int.max
//                for (int k = max(j-target,0); k <= min(M,j+target); k++)
                for k in max(j-target,0)...min(M,j+target)
                {
                    dp[i][j] = min(dp[i][j], dp[i][k] + abs(A[i] - j))
                }
            }
        }
     
        var res = Int.max
        for j in 0..<M
        {
            res = min(res, dp[n - 1][j])
        }
        print(res)
    }
    
    func sumRepeatedKeyValues(strArr: [String])
    {
        var dict:[String: Int] = [:]

        for str in strArr
        {
//            let strChars = str.components(separatedBy: ":")
            let strChars = str.split(separator: ":")
            let key = strChars[0]
            var value = Int(strChars[1])!

            let keyExists = dict[String(key)] != nil
            if keyExists
            {
                let existingValue = Int(dict[String(key)]!)
                value = existingValue + value
            }

            if value != 0
            {
                dict.updateValue(value, forKey: String(key))
            }
        }
        let sortedDict = dict.sorted(by: <)
        let outputStr = (sortedDict.compactMap({(key,value) -> String in
        return "\(key):\(value)"
        }) as Array).joined(separator: ",")
        
        print(outputStr)
    }
    
    func stringReduction(str: String) -> Int
    {
        var countA = 0
        var countB = 0
        var countC = 0
      
        for char in str
        {
            if char == "A" || char == "a"
            {
                countA += 1
            }
            else if char == "B" || char == "b"
            {
                
                countB += 1
            }
            else if char == "C" || char == "c"
            {
                countC += 1
            }
        }
      
        if countA == 0 && countB == 0
        {
            return countC
        }
        else if countA == 0 && countC == 0
        {
            return countB
        }
        else if countB == 0 && countC == 0
        {
            return countA
        }
    
        if (countA % 2) == 0 && (countB % 2) == 0 && (countC % 2) == 0
        {
          return 2
        }
        else if (countA%2) == 1 && (countB%2) == 0 && (countC%2) == 1
        {
            return 2
        }

        return 1
    }
    
    func getDecimalFromBits(bits: [Int])-> Int
    {
        var result = 0
        var index = 0
        for bit in bits
        {
            result += bit * Int(pow(Double(-2), Double(index)))
            index += 1
        }
        
        return result
    }
    
    func getBitsFromDecimal(number: Int)-> [Int]
    {
        var number = -number
        var result = [Int]()
        while number != 0
        {
            result.append(number % 2)
            number /= -2
        }
        
        return result
    }
    

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }
}

