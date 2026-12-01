-- Kumiko's Option+number shortcuts go through Karabiner (see the Karabiner note in
-- kumiko.toml). After a Karabiner update macOS can leave its background daemon off, and the
-- shortcuts then fail silently. Warn when the daemon is down, and again when it is back.

local loginItems = "x-apple.systempreferences:com.apple.LoginItems-Settings.extension"

local function daemonRunning()
	local _, ok = hs.execute("/usr/bin/pgrep -U 0 -f Karabiner-Core-Service")
	return ok == true
end

local wasRunning = true
local warning

local function check()
	local running = daemonRunning()
	if running == wasRunning then
		return
	end
	wasRunning = running
	if warning then
		warning:withdraw()
		warning = nil
	end
	if running then
		hs.notify.new({ title = "Karabiner is back", informativeText = "Option+number works again." }):send()
	else
		warning = hs.notify
			.new(function()
				hs.urlevent.openURL(loginItems)
			end, {
				title = "Karabiner is not running",
				informativeText = "Option+number won't reach Kumiko. Click to allow Karabiner in Login Items.",
				withdrawAfter = 0,
			})
			:send()
	end
end

check()
KarabinerWatch = hs.timer.doEvery(60, check)
