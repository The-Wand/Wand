///
/// Copyright 2569 Aleksander Kozin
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

//TODO: enable evolution support
import OrMacro

infix   operator ++ : AdditionPrecedence

//TODO: #54 Rewrite to return Proxy as Child
//Test
//---According to Highload test its can be necessary to store Cores `Weak`ly. But how much it cost?
extension Core {
    
    public
    typealias `Self` = Core
    
    public
    typealias Children = [UInt32: any Wanded]
    
    @inline(__always)
    public
    var children: Children? {
        `get`(for: (\Core.children)|) //#function
    }

    @inlinable
    public
    func children<T: Wanded>(for id: UInt32) -> T? {
        children?[id] as? T
    }
    
    @discardableResult
    @inlinable
    public
    func set<T: Wanded>(child: T?, for id: UInt32) -> T? {
        
        child.wand.scope[.parent] = self
        
        var children = children ?? .init()
        children[id] = child
        scope[(\Core.children)|] = children
        
        return child
    }
    
    //TODO: Update to and fix
    @inline(__always)
    public
    func parent(for sender: Any? = nil) -> Self? {
        sender == nil ? nil : (`get`(for: .parent) ?? root)
    }
    //    @inline(__always)
    //    public
    //    var parent: Self? {
    //        `get`(for: (\Core.parent)|) ?? root //#function
    //    }
    
    @inline(__always)
    public
    func parent(for sender: Any? = nil) -> String {
        #function
    }
    
    //TODO: add Shedinger's parent tests
    @inlinable
    public
    var root: Self {
        if let wand = Core.all[-1]?.item {
            return wand
        }
        
        let wand = Core()
        Core.all[-1] = Weak(item: wand)
        return wand
    }
    
}

@inline(__always)
public
func ++(wand: Core, id: UInt32? = nil) -> Core {
    
    let children = wand.children
    
    if let id, let stored = children?[id] {
        return stored as! Core
    } else {
        
        let child = Core(id: id)
        wand.set(child: child, for: child.id)
        return child
    }
}

@discardableResult
@inline(__always)
public
func ++<T: Wanded>(wand: Core, child: T) -> T {
    wand.set(child: child, for: child.wand.id)!
}

@discardableResult
@inline(__always)
postfix
public
func ++(wand: Core) -> Core {
    
    let children = Core()
    return wand.set(child: children, for: children.id)!
}

//Remove childs
infix   operator -- : AdditionPrecedence

@inline(__always)
public
func --<T: Wanded>(wand: Core, id: UInt32) -> T? {
    
    guard var children = wand.children, let child = children[id] as? T else {
        return nil
    }
    
    child.wand.scope[.parent] = nil
    
//    child.wand + (nil & \Core.parent)
    
    children[id] = nil
    wand.scope[(\Core.children)|] = children
    
    return child
}

@discardableResult
@inline(__always)
public
func --<T: Wanded>(wand: Core, child: T) -> T {
    wand.set(child: nil, for: child.wand.id)!
}


extension Core {
    
    struct Control: Expecting {
        let id: UInt32
        let sender: Core
    }
    
    enum State: Int {
        case `default`
        case exteneded
    }
    
    @inline(__always)
    func connect() {
        
        //Parent
//        self | { (command: Control) in
//            
//            command.sender + Control(id: 0xC247, sender: self)
//            
//            self | { (children: Children) in
//                
//            }
//        }
        
        //Child
        self | { (command: Control) in
            
            let sender = command.sender
            if sender.id > self.id {
                self + State.exteneded
                sender ++ self
            }
        }
        
    }
    
}

extension Core.Key {
    
    @inline(__always)
    public
    static
    var parent: String {
        #function
    }
    
    
}
