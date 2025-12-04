const std = @import("std");
const input = @embedFile("./inputs/day1.txt");

pub fn main() !void {
    var it = std.mem.splitSequence(u8, input, "\r\n");

    var pos: i32 = 50;
    var zeros: i32 = 0;

    while (it.next()) |line| {
        const direction = line[0];
        const num = std.fmt.parseInt(i32, line[1..], 10) catch |err| {
            std.debug.print("failed to parse int from line: {s}\n", .{line});
            return err;
        };

        var passes: i32 = 0;
        if (direction == 'R') {
            var steps_to_zero: i32 = 0;
            if (pos == 0) {
                steps_to_zero = 100;
            } else {
                steps_to_zero = 100 - pos;
            }
            if (num >= steps_to_zero) {
                passes = @divTrunc(num - steps_to_zero, 100) + 1;
            }
        } else if (direction == 'L') {
            var steps_to_zero: i32 = 0;
            if (pos == 0) {
                steps_to_zero = 100;
            } else {
                steps_to_zero = pos;
            }
            if (num >= steps_to_zero) {
                passes = @divTrunc(num - steps_to_zero, 100) + 1;
            }
        } else {
            std.debug.print("unknown direction: {c}\n", .{direction});
        }
        zeros += passes;

        if (direction == 'R') {
            pos = @mod(pos + num, 100);
        } else if (direction == 'L') {
            pos = @mod(pos - num, 100);
        }
    }
    std.debug.print("final position: {d}, zeros: {d}\n", .{ pos, zeros });
}
