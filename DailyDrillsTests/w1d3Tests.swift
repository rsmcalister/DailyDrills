//
// 
//


@testable import DailyDrills
import Testing

struct w1d3Tests {
    let test = w1d3()
    
    @Test func p0001_TwoSum_example() {
        #expect(test.twoSum([2, 7, 11, 15], 9) == [0, 1])
        #expect(test.twoSum([3, 2, 4], 6) == [1, 2])
        #expect(test.twoSum([3, 2, 3], 6) == [0, 2])
        #expect(test.twoSum([3, 3], 6) == [0, 1])
    }

    @Test func p0242_ValidAnagram_example() {
        #expect(test.isAnagram("anagram", "nagaram"))
        #expect(!test.isAnagram("rat", "car"))
    }

}
