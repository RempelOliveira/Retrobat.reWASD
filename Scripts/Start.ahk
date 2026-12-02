#Include Profiles.ahk

START_Rewasd() {
	if !FileExist(GET_EnvVar("reWASDCommandLine")) {
		try {
			SplitPath(
				Trim(RegExReplace(RegRead("HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\reWASD", "DisplayIcon"), ',"?\d+$'), '"')
					, , &reWASDPath
			)
		}
		catch {
			try SplitPath(
				ProcessGetPath("reWASDEngine.exe")
					, , &reWASDPath
			)
		}

		reWASDCommandLine := (IsSet(reWASDPath) ? reWASDPath : A_ProgramFiles . "\reWASD") . "\reWASDCommandLine.exe"

		if FileExist(reWASDCommandLine)
			SET_EnvVar "reWASDCommandLine", reWASDCommandLine
	}

	CHANGE_Profile()
}

START_Retrobat() {
	static RetrobatPath, RetrobatWorkDir

	if !IsSet(RetrobatPath) {
		SplitPath(
			A_ScriptDir "\..\..\..\RetroBat.exe"
				, , &RetrobatWorkDir
		)

		RetrobatPath := RetrobatWorkDir "\RetroBat.exe"
	}

	if FileExist(RetrobatPath)
		RunWait RetrobatPath, RetrobatWorkDir

	FINISH_Rewasd()
}

FINISH_Rewasd() {
	CHANGE_Profile()

	Loop 3 {
		if !(pid := ProcessClose("Engine.exe")) || ProcessWaitClose(pid, 2)
			break
	}

	if A_UserName = "Moonlight"
		Shutdown 0
}

START_Rewasd()
START_Retrobat()
