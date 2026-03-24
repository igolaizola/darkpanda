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

const js = @import("../js/js.zig");

pub fn registerTypes() []const type {
    return &.{ NetworkInformation };
}

const NetworkInformation = @This();

_downlink: f64 = 10.0,
_effectiveType: []const u8 = "4g",
_rtt: u32 = 50,
_saveData: bool = false,

fn getDownlink(self: *const NetworkInformation) f64 {
    return self._downlink;
}

fn getEffectiveType(self: *const NetworkInformation) []const u8 {
    return self._effectiveType;
}

fn getRtt(self: *const NetworkInformation) u32 {
    return self._rtt;
}

fn getSaveData(self: *const NetworkInformation) bool {
    return self._saveData;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(NetworkInformation);
    pub const Meta = struct {
        pub const name = "NetworkInformation";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const downlink = bridge.accessor(getDownlink, null, .{});
    pub const effectiveType = bridge.accessor(getEffectiveType, null, .{});
    pub const rtt = bridge.accessor(getRtt, null, .{});
    pub const saveData = bridge.accessor(getSaveData, null, .{});
};
