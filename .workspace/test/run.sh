#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
"${LUA:-lua}" .workspace/test/smoke/security.lua
"${LUA:-lua}" .workspace/test/smoke/apply_skin_bounds.lua
"${LUA:-lua}" .workspace/test/smoke/login_reconcile.lua
"${LUA:-lua}" .workspace/test/smoke/login_hair_colour.lua
"${LUA:-lua}" .workspace/test/smoke/camera_zoom.lua
"${LUA:-lua}" .workspace/test/smoke/shop_zones.lua
"${LUA:-lua}" .workspace/test/smoke/session_open.lua
"${LUA:-lua}" .workspace/test/smoke/head_overlays.lua
"${LUA:-lua}" .workspace/test/smoke/camera_category.lua
"${LUA:-lua}" .workspace/test/smoke/camera_bones.lua
"${LUA:-lua}" .workspace/test/smoke/shop_interaction.lua
"${LUA:-lua}" .workspace/test/smoke/radar_hide.lua
"${LUA:-lua}" .workspace/test/smoke/rotate_end.lua
"${LUA:-lua}" .workspace/test/smoke/rotate_lock.lua
"${LUA:-lua}" .workspace/test/smoke/rotate_control.lua
"${LUA:-lua}" .workspace/test/smoke/tattoo_undress.lua
"${LUA:-lua}" .workspace/test/smoke/tattoo_peds.lua
"${LUA:-lua}" .workspace/test/smoke/tattoo_stacking.lua
"${LUA:-lua}" .workspace/test/smoke/barber_top.lua
"${LUA:-lua}" .workspace/test/smoke/quicktoggle.lua
"${LUA:-lua}" .workspace/test/smoke/stock_compat.lua
