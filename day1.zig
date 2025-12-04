const std = @import("std");
const input = @embedFile("./inputs/day1.txt");

pub fn main() !void {
    var it = std.mem.splitSequence(u8, input, "\r\n");

    var start: i32 = 50;
    var zeros: i32 = 0;

    while (it.next()) |line| {
        // std.debug.print("line: {d}\n", .{line.len});
        const direction = line[0];
        // const num_str = line[1..];
        // std.debug.print("num_str: {s}\n", .{num_str});
        // std.debug.print("{d}\n", .{num_str.len});
        const num = std.fmt.parseInt(i32, line[1..], 10) catch |err| {
            std.debug.print("failed to parse int from line: {s}\n", .{line});
            return err;
        };
        // std.debug.print("direction: {c}, num: {d}\n", .{ direction, num });

        if (direction == 'R') {
            start += num;
        } else if (direction == 'L') {
            start -= num;
        } else {
            std.debug.print("unknown direction: {c}\n", .{direction});
        }

        start = @mod(start, 100);

        if (start == 0) {
            zeros += 1;
        }
    }
    std.debug.print("final position: {d}, zeros: {d}\n", .{ start, zeros });
}
