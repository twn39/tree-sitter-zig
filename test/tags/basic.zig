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

/// Top-level helper
pub fn main() void {
//     ^ definition.function
    const p = Point{ .x = 3, .y = 4 };
    _ = p.normSq();
    //    ^ reference.call
    helper();
    // ^ reference.call
}
