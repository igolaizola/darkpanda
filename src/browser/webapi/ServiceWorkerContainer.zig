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
const Page = @import("../Page.zig");

pub fn registerTypes() []const type {
    return &.{ ServiceWorkerContainer };
}

const ServiceWorkerContainer = @This();

pub fn getRegistrations(_: *const ServiceWorkerContainer, page: *Page) !js.Promise {
    const arr = try page.js.local.?.createArray(0);
    return page.js.local.?.resolvePromise(arr);
}

pub fn register(_: *const ServiceWorkerContainer, _: []const u8, _: ?js.Value, page: *Page) !js.Promise {
    // Service workers are not supported.
    return page.js.local.?.rejectErrorPromise(.{ .dom_exception = .{ .err = error.NotSupportedError } });
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(ServiceWorkerContainer);
    pub const Meta = struct {
        pub const name = "ServiceWorkerContainer";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const empty_with_no_proto = true;
    };
    pub const getRegistrations = bridge.function(getRegistrations, .{});
    pub const register = bridge.function(register, .{});
};
