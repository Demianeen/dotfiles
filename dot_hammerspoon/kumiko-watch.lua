-- Karabiner hands every Kumiko Option shortcut to Kumiko itself, so while Kumiko is not running
-- those keys do nothing. Start it again when it has stopped, unless the yabai stack is in use
-- (`wm-switch yabai` quits Kumiko on purpose).

local function running(name)
	local _, ok = hs.execute("/usr/bin/pgrep -x " .. name)
	return ok == true
end

local function check()
	if running("KumikoApp") or running("yabai") then
		return
	end
	hs.execute("/usr/bin/open -a Kumiko")
	hs.notify.new({ title = "Kumiko had stopped", informativeText = "Started it again." }):send()
end

KumikoWatch = hs.timer.doEvery(15, check)
