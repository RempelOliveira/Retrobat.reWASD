START_Steam() {
    Run RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Valve\Steam", "InstallPath") "\Steam.exe -silent", "", "Min"
}

FINISH_Steam() {
	While ProcessExist("steam.exe") {
		ProcessClose "steam.exe"
		Sleep 2000
	}

	While ProcessExist("steamservice.exe") {
		ProcessClose "steamservice.exe"
		Sleep 2000
	}
}
