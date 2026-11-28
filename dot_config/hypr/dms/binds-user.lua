-- DMS user keybind overrides (edit via Control Center or dms; do not remove this header)

hl.unbind("SUPER + D")
hl.bind("SUPER + D", hl.dsp.exec_cmd("dms ipc call spotlight toggle"), { description = "dms ipc call spotlight toggle" })
hl.unbind("SUPER + Return")
hl.bind("SUPER + Return", hl.dsp.exec_cmd("ghostty"), { description = "ghostty" })
hl.unbind("SUPER + Q")
hl.unbind("SUPER + T")
hl.unbind("SUPER + space")
hl.unbind("SUPER + SHIFT + Q")
hl.bind("SUPER + SHIFT + Q", hl.dsp.window.close(), { description = "Close window" })
for key, dir in pairs({ left = "l", down = "d", up = "u", right = "r" }) do
	hl.unbind("SUPER + SHIFT + " .. key)
	hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ direction = dir, group_aware = true }), { description = "Move window or group" })
end
for key, d in pairs({ left = { -40, 0 }, right = { 40, 0 }, up = { 0, -40 }, down = { 0, 40 } }) do
	hl.unbind("SUPER + ALT + " .. key)
	hl.bind("SUPER + ALT + " .. key, hl.dsp.window.resize({ x = d[1], y = d[2], relative = true }), { repeating = true, description = "Resize window" })
end
hl.bind("SUPER + G", hl.dsp.group.toggle(), { description = "Toggle group" })
hl.bind("SUPER + SHIFT + G", hl.dsp.group.lock_active({ action = "toggle" }), { description = "Lock group" })
hl.unbind("SUPER + CTRL + left")
hl.bind("SUPER + CTRL + left", hl.dsp.group.prev(), { description = "Previous window in group" })
hl.unbind("SUPER + CTRL + right")
hl.bind("SUPER + CTRL + right", hl.dsp.group.next(), { description = "Next window in group" })
