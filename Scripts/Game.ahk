#Include Profiles.ahk

if A_Args.Length < 2
	ExitApp

Emulationstation := "ahk_exe emulationstation.exe"

START_Game() {
	Run '"' A_Args[2] '"', A_Args[1]
}

CLOSE_GameMenu() {
	ProcessName := "ahk_exe " . A_Args[2]

	if WinWait(ProcessName, , 10) {
		WinActivate ProcessName

		if WinWaitActive(ProcessName, , 3)
			Send "{Enter}"
	}
}

if A_Args.Has(3) && A_Args[3] != ""
	CHANGE_Profile(A_Args[3])

if A_Args.Has(4) && A_Args[4] = "hide-emulationstation"
	WinMinimize(Emulationstation)

START_Game()

if A_Args.Has(5) && A_Args[5] = "skip-menu"
	CLOSE_GameMenu()

if A_Args.Has(3) && A_Args[3] = "steam-joystick"
	ProcessWait(A_Args[2], 30)

Loop {
	IsRunning := false
	Sleep 2000

	for process in StrSplit(A_Args[2] . (A_Args.Has(6) && A_Args[6] != "" ? "|" . A_Args[6] : ""), "|") {
		if ProcessExist(process) {
			IsRunning := true
			break
		}
	}

} until !IsRunning

if A_Args.Has(4) && A_Args[4] = "hide-emulationstation"
	WinRestore(Emulationstation)

if WinExist(Emulationstation)
	WinActivate(Emulationstation)

if A_Args.Has(3) && A_Args[3] != ""
	CHANGE_Profile()
