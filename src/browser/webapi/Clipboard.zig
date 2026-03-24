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
    return &.{ Clipboard };
}

const Clipboard = @This();

pub fn readText(_: *const Clipboard, page: *Page) !js.Promise {
    return page.js.local.?.resolvePromise("");
}

pub fn writeText(_: *const Clipboard, _: []const u8, page: *Page) !js.Promise {
    return page.js.local.?.resolvePromise(null);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Clipboard);
    pub const Meta = struct {
        pub const name = "Clipboard";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const empty_with_no_proto = true;
    };
    pub const readText = bridge.function(readText, .{});
    pub const writeText = bridge.function(writeText, .{});
};
