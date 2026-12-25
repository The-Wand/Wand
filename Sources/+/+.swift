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

/// Objects
@discardableResult
@inline(__always)
public
func +<T>(wand: Core, raw: (T, String) ) -> T {

    let object = raw.0
    let key = wand.save(object, for: raw.1)
    
    wand.handlers[key]

    //TODO: Experiment with addons syntax
//        .all
//        .all.one
//    
//        .all.every
//        .all.while
//    
//        .any
//        .any.one
//    
//        .any.every
//        .any.while
//    
//        .undefined
//        .undefined.one
//    
//        .undefined.every
//        .undefined.while
//
//    guard let stored = wand.handlers[key, default: {
//        
//    }]
//    else {
//        return object
//    }
    
    //TODO: Refactor
    //Answer the questions
    if let stored = wand.handlers[key] {
         
        //From head
        if let tail = (stored.last as? Ask<T>)?.head(object) {
            //Save
            wand.handlers[key] = (tail, stored.cleaner)
        } else {
            //Clean
            stored.cleaner?() //TODO:name: deinit?
            wand.handlers[key] = nil
        }
        
    } else {
        wand.handle(object: object, for: .undefined)
    }
    
    //Handle Ask.any
    //TODO: Make `.any` duty optional
    wand.handle(object: object, for: .any)

    return object
}

extension Core {
    
    @inlinable
    internal
    func handle<T>(object: T, for key: Key) {
        
        guard let tail = wand.handlers[key]?.last as? Ask<Any> else {
            return
        }
        
        let head = tail.next
        wand.handle(object, head: head, tail: tail)
        tail.next = head
    }
    
}

@discardableResult
@inline(__always)
public
func +<T>(wand: Core?, object: T) -> T {
    guard let wand else {
        return object
    }

    return wand + (object, T.self|)
}

/// Sequence
//infix   operator ...+
//
//extension Core {
//    
//    public
//    typealias Sequenced<T> = (obj: T, Core.Key)
//    
//}
//
//@inline(__always)
//public
//func ...+<T>(wand: Core, sequenced: Core.Sequenced<T>) where T == any Sequence {
//    sequenced.obj.forEach {
//        wand + $0
//    }
//}
