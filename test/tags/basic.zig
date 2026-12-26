/// A 2D point
const Point = struct {
//    ^ definition.class
    x: i32,
    y: i32,

    /// Compute squared length
    pub fn normSq(self: Point) i32 {
    //     ^ definition.method
        return self.x * self.x + self.y * self.y;
    }
};

const Color = enum {
//    ^ definition.class
    red,
    green,

    pub fn isRed(self: Color) bool {
    //     ^ definition.method
        return self == .red;
    }
};

const Value = union(enum) {
//    ^ definition.class
    int: i32,

    pub fn get(self: Value) i32 {
    //     ^ definition.method
        return self.int;
    }
};

const Handle = opaque {
//    ^ definition.class
    pub fn close(self: *Handle) void {
    //     ^ definition.method
        _ = self;
    }
};

/// I/O error set
const IoError = error{
//    ^ definition.class
    EndOfStream,
    OutOfMemory,
};

/// Top-level helper
pub fn main() void {
//     ^ definition.function
    const p = Point{ .x = 3, .y = 4 };
    _ = p.normSq();
    //    ^ reference.call
    helper();
    // ^ reference.call
}
