///
/// Copyright 2020 Aleksander Kozin
///
/// Licensed under the Apache License, Version 2.0 (the "License");
/// you may not use this file except in compliance with the License.
/// You may obtain a copy of the License at
///
///     http://www.apache.org/licenses/LICENSE-2.0
///
/// Unless required by applicable law or agreed to in writing, software
/// distributed under the License is distributed on an "AS IS" BASIS,
/// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
/// See the License for the specific language governing permissions and
/// limitations under the License.
///
/// Created by Aleksander Kozin
/// The Wand

import CoreLocation

import Wand
import XCTest

class All_Tests: XCTestCase {

    //TODO: Fix
//    func test_All() throws {
//        
//        let e = expectation()
//        e.expectedFulfillmentCount = 2
//        
//        weak
//        var wand: Core!
//        wand = Point.one | String.one |? .all { _ in
//            e.fulfill()
//        }
//        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [weak wand] in
//            wand + Point.any
//        }
//        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [weak wand] in
//            wand + String.any
//        }
//        
//        waitForExpectations()
//    }
    
    //TODO: Move call to another location
    //https://github.com/swiftlang/swift/blob/6228f6664b2322eb531f7f50b416650618600585/stdlib/public/SwiftShims/swift/shims/RefCount.h#L1109
//    func test_All_reopen() throws {
//        
//        let e = expectation()
//        
//        //TODO: Should `Ask` be possible to switch `Expecting` like state?
//        weak
//        var wand: Core!
//        wand = Point.one | String.one |? .all {
//
//            $0 | { (location: CLLocation) in
//                e.fulfill()
//            }
//            
//        }
//        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [weak wand] in
//            wand + Point.any
//        }
//        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [weak wand] in
//            wand + String.any
//        }
//        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [weak wand] in
//            wand + CLLocation.any
//        }
//        
//        waitForExpectations()
//    }

}
