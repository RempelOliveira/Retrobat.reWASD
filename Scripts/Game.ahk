#Include Profiles.ahk

Emulationstation := "ahk_exe emulationstation.exe"

START_Game() {
	Run A_Args[2],A_Args[1]
}

CLOSE_GameMenu() {
	ProcessName := "ahk_exe " . A_Args[2]

	if WinWait(ProcessName,,10) {
		while not WinActive(ProcessName) {
			WinActivate ProcessName
		}
	}

	Send "{Enter}"
}

if A_Args.Has(3) AND A_Args[3] != ""
	CHANGE_Profile(A_Args[3])

if A_Args.Has(4) AND A_Args[4] = "hide-emulationstation"
	WinMinimize(Emulationstation)

START_Game()

if A_Args.Has(5) AND A_Args[5] = "skip-menu"
	CLOSE_GameMenu()

loop {
    IsRunning := false
	Sleep A_Args.Has(3) AND A_Args[3] == "steam-joystick" ? 20000 : 2000

    for process in StrSplit(A_Args[2] (A_Args.Has(6) AND A_Args[6] != "" ? "|" . A_Args[6]: ""), "|") {
		if ProcessExist(process) {
            IsRunning := true
            break
        }
    }

} until !IsRunning

if A_Args.Has(4) AND A_Args[4] = "hide-emulationstation"
	WinMaximize(Emulationstation)

if A_Args.Has(3) AND A_Args[3] != ""
	CHANGE_Profile("xbox360")
