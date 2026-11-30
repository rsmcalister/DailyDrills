//
// 
//


import Foundation

struct w1d3 {
    // DailyDrills/Problems/P0001_TwoSum.swift
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        // TODO: solve without AI, out loud, 25-minute timer
        for i in 0..<nums.count {
            for j in 1..<nums.count {
                if i != j,
                   nums[i] + nums[j] == target {
                    return [i,j]
                }
            }
        }
        return []
    }

    // DailyDrills/Problems/P0242_ValidAnagram.swift
    func isAnagram(_ s: String, _ t: String) -> Bool {
        // TODO: solve without AI, out loud, 25-minute timer
        guard s.count == t.count else {
            return false
        }

        var countS = [Character: Int]()
        var countT = [Character: Int]()

        let sArray = Array(s)
        let tArray = Array(t)

        for i in 0..<sArray.count {
            countS[sArray[i], default: 0] += 1
            countT[tArray[i], default: 0] += 1
        }

        return countS == countT
    }
}
