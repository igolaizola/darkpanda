// Copyright (C) 2023-2026 Lightpanda (Selecy SAS)
//
// Francis Bouvier <francis@lightpanda.io>
// Pierre Tachoire <pierre@lightpanda.io>
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

const std = @import("std");
const js = @import("../js/js.zig");
const Page = @import("../Page.zig");

pub fn registerTypes() []const type {
    return &.{ BatteryManager };
}

const BatteryManager = @This();

_charging: bool = true,
_chargingTime: f64 = 0,
_dischargingTime: f64 = std.math.inf(f64),
_level: f64 = 1.0,

fn getCharging(self: *const BatteryManager) bool {
    return self._charging;
}

fn getChargingTime(self: *const BatteryManager) f64 {
    return self._chargingTime;
}

fn getDischargingTime(self: *const BatteryManager) f64 {
    return self._dischargingTime;
}

fn getLevel(self: *const BatteryManager) f64 {
    return self._level;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(BatteryManager);
    pub const Meta = struct {
        pub const name = "BatteryManager";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const charging = bridge.accessor(getCharging, null, .{});
    pub const chargingTime = bridge.accessor(getChargingTime, null, .{});
    pub const dischargingTime = bridge.accessor(getDischargingTime, null, .{});
    pub const level = bridge.accessor(getLevel, null, .{});
};
