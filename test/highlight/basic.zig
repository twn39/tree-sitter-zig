//! Module documentation comment
// ^ comment.documentation

/// Item documentation comment
// ^ comment.documentation

//// Regular separator comment
// ^ comment

// Regular comment
// ^ comment

const MAX_SIZE: usize = 64;
//    ^ constant
//              ^ type.builtin

const Point = struct {
//    ^ type
//            ^ keyword.type
    x: i32,
//  ^ variable.member
    y: i32,
};

pub fn add(lhs: i32, rhs: i32) i32 {
//  ^ keyword.function
//     ^ function
//         ^ variable.parameter
    const sum = lhs + rhs;
//        ^ variable
//              ^ variable.parameter
    return sum;
//  ^ keyword.return
//         ^ variable
}
