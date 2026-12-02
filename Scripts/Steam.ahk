START_Steam() {
	static Steam := ""

	if !Steam {
		try {
			Steam := RegRead("HKCU\Software\Valve\Steam", "SteamExe")
		}
		catch {
			try SplitPath(RegRead("HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Steam", "UninstallString"), , &SteamPath)

			if IsSet(SteamPath)
				Steam := SteamPath "\Steam.exe"
		}

		if !Steam || !FileExist(Steam)
			Steam := (EnvGet("ProgramFiles(x86)") || A_ProgramFiles) "\Steam\Steam.exe"
	}

	if Steam && FileExist(Steam) && !ProcessExist("steam.exe")
		Run '"' Steam '" -silent', , "Min"
}

FINISH_Steam() {
	for proc in ["steam.exe", "steamservice.exe"] {
		Loop 3 {
			if !(pid := ProcessClose(proc)) || ProcessWaitClose(pid, 2)
				break
		}
	}
}