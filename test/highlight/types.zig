const std = @import("std");
//    ^ module
//          ^ keyword.import
//                  ^ string

const IoError = error{ OutOfMemory };
//    ^ type
//              ^ keyword

pub const Flags = packed struct(u8) {
// <- keyword.modifier
//  ^ keyword
//        ^ type
//                ^ keyword.modifier
//                       ^ keyword.type
//                              ^ type.builtin
    read: bool = false,
//  ^ variable.member
//        ^ type.builtin
//               ^ boolean
    _unused: ?*const u8 = null,
//                        ^ constant.builtin
};

const Mode = enum {
//           ^ keyword.type
    fast,
//  ^ constant
    slow,
};
