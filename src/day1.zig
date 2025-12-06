const std = @import("std");
const mem = std.mem;
const math = std.math;

const data = @embedFile("inputs/day1_part1.txt");

pub fn day1_part1() !void {
    var current_rot: i16 = 50;
    var zero_count: i16 = 0;
    var lines = mem.tokenizeAny(u8, data, "\n");

    while (lines.next()) |line| {
        const rotation: i16 = try std.fmt.parseInt(i16, line[1..], 10);

        switch (line[0]) {
            'L' => {
                current_rot = @mod(current_rot - rotation, 100);
            },
            'R' => current_rot = @mod(current_rot + rotation, 100),
            else => {},
        }

        if (current_rot == 0) {
            zero_count += 1;
        }
    }

    std.debug.print("DAY 1 part 1: {d}\n", .{zero_count});
}

pub fn day1_part2() !void {
    var current_rot: i16 = 50;
    var zero_count: i16 = 0;
    var lines = mem.tokenizeAny(u8, data, "\n");

    while (lines.next()) |line| {
        const rotation: i16 = try std.fmt.parseInt(i16, line[1..], 10);
        var tmp_rot: i16 = 0;

        switch (line[0]) {
            'L' => {
                tmp_rot = current_rot - rotation;
                current_rot = @mod(tmp_rot, 100);
            },
            'R' => {
                tmp_rot = current_rot + rotation;
                current_rot = @mod(tmp_rot, 100);
            },
            else => {},
        }
        if (tmp_rot == 0)
            zero_count += 1;
        if (tmp_rot > 99) {
            const inc =
                try math.divTrunc(i16, tmp_rot, 100);
            zero_count += inc;
        }
        if (tmp_rot < 0) {
            const inc =
                try math.divCeil(i16, -1 * tmp_rot, 100);
            zero_count += inc;
        }
    }

    std.debug.print("DAY 1 PART 2: {d}\n", .{zero_count});
}
