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
    return &.{ Geolocation, GeolocationPosition, GeolocationCoordinates };
}

const Geolocation = @This();

pub fn getCurrentPosition(_: *const Geolocation, success: js.Function.Temp, error_cb: ?js.Function.Temp, options: ?js.Value, page: *Page) !void {
    _ = error_cb;
    _ = options;

    const coords = try page._factory.create(GeolocationCoordinates{});
    const pos = try page._factory.create(GeolocationPosition{
        ._coords = coords,
        ._timestamp = @intCast(std.time.milliTimestamp()),
    });

    // For now, call it synchronously or use a timer if we want to be more spec-compliant.
    // In this codebase, most "easy" implementations are direct.
    // However, specs usually require async. 
    // Given the previous implementations (getBattery, clipboard), we are returning promises that resolve immediately.
    // Geolocation uses callbacks.
    
    var ls: js.Local.Scope = undefined;
    page.js.localScope(&ls);
    defer ls.deinit();

    const success_local = ls.toLocal(success);
    _ = try success_local.call(js.Value, .{pos});
}

pub fn watchPosition(self: *const Geolocation, success: js.Function.Temp, error_cb: ?js.Function.Temp, options: ?js.Value, page: *Page) !u32 {
    try self.getCurrentPosition(success, error_cb, options, page);
    return 1; // Dummy ID
}

pub fn clearWatch(_: *const Geolocation, _: u32) void {}

pub const GeolocationCoordinates = struct {
    _latitude: f64 = 40.7532,
    _longitude: f64 = -73.9822,
    _altitude: ?f64 = null,
    _accuracy: f64 = 100.0,
    _altitudeAccuracy: ?f64 = null,
    _heading: ?f64 = null,
    _speed: ?f64 = null,

    pub const JsApi = struct {
        pub const bridge = js.Bridge(GeolocationCoordinates);
        pub const Meta = struct {
            pub const name = "GeolocationCoordinates";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const latitude = bridge.property(@as(f64, 40.7532), .{ .template = false, .readonly = true });
        pub const longitude = bridge.property(@as(f64, -73.9822), .{ .template = false, .readonly = true });
        pub const altitude = bridge.property(null, .{ .template = false, .readonly = true });
        pub const accuracy = bridge.property(@as(f64, 100.0), .{ .template = false, .readonly = true });
        pub const altitudeAccuracy = bridge.property(null, .{ .template = false, .readonly = true });
        pub const heading = bridge.property(null, .{ .template = false, .readonly = true });
        pub const speed = bridge.property(null, .{ .template = false, .readonly = true });
    };
};

pub const GeolocationPosition = struct {
    _coords: *GeolocationCoordinates,
    _timestamp: u64,

    fn getCoords(self: *const GeolocationPosition) *GeolocationCoordinates {
        return self._coords;
    }

    fn getTimestamp(self: *const GeolocationPosition) u64 {
        return self._timestamp;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(GeolocationPosition);
        pub const Meta = struct {
            pub const name = "GeolocationPosition";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const coords = bridge.accessor(getCoords, null, .{});
        pub const timestamp = bridge.accessor(getTimestamp, null, .{});
    };
};

pub const JsApi = struct {
    pub const bridge = js.Bridge(Geolocation);
    pub const Meta = struct {
        pub const name = "Geolocation";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const empty_with_no_proto = true;
    };
    pub const getCurrentPosition = bridge.function(Geolocation.getCurrentPosition, .{});
    pub const watchPosition = bridge.function(Geolocation.watchPosition, .{});
    pub const clearWatch = bridge.function(Geolocation.clearWatch, .{});
};
