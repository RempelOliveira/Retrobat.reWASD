#Include Vars.ahk
#Include Profiles.ahk

START_Rewasd() {
	if not GET_EnvVar("reWASDCommandLine") {
		loop files A_ProgramFiles . "\reWASDCommandLine.exe", "R" {
			SET_EnvVar "reWASDCommandLine",
				A_LoopFilePath
		}
	}

	CHANGE_Profile("xbox360")
	START_Retrobat()
}

START_Retrobat() {
	RunWait "..\..\..\emulationstation\"
		. "emulationstation.exe"

	FINISH_Rewasd()
}

FINISH_Rewasd() {
	CHANGE_Profile()

	While ProcessExist("Engine.exe") {
		ProcessClose "Engine.exe"
		Sleep 2000
	}
}

START_Rewasd()
