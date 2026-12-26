pub fn run(items: []const u32, opt: ?u32) !u32 {
//  ^ keyword.function
//     ^ function
//         ^ variable.parameter
    defer cleanup();
//  ^ keyword
//        ^ function.call
    errdefer |err| log(err);
//  ^ keyword
//            ^ variable.parameter
    const val = blk: {
//              ^ label
        if (opt) |v| {
//      ^ keyword.conditional
//                ^ variable.parameter
            break :blk v;
//          ^ keyword.repeat
//                 ^ label
        } else {
//        ^ keyword.conditional
            break :blk try fallback();
//                     ^ keyword.exception
        }
    };
    for (items) |it| {
//  ^ keyword.repeat
        if (it == 0) continue;
//                   ^ keyword.repeat
    }
    return switch (val) {
//         ^ keyword.conditional
        0 => unreachable,
//           ^ constant.builtin
        else => val,
    };
}
