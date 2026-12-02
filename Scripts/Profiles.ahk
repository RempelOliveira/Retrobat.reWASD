#Include Vars.ahk
#Include Steam.ahk

GET_SunshineProfile() {
	if !GET_EnvVar("SunshineProfile") {
		if !FileExist(GET_EnvVar("SunshineConf")) {
			try {
				SunshinePath := RegRead("HKLM\SOFTWARE\LizardByte\Sunshine")
			}
			catch {
				try SplitPath(ProcessGetPath("sunshine.exe"), , &SunshinePath)
			}

			if IsSet(SunshinePath)
				SET_EnvVar "SunshineConf", SunshinePath . "\config\sunshine.conf"
		}

		SunshineConf := GET_EnvVar("SunshineConf")

		SET_EnvVar "SunshineProfile",
			(SunshineConf && FileExist(SunshineConf) && RegExMatch(FileRead(SunshineConf), "im)^gamepad\s*=\s*(\w+)", &m)) ? StrLower(m[1]) : "auto"
	}

	return GET_EnvVar("SunshineProfile")
}

CLEAR_Profile() {
	if reWASDCommandLine := GET_EnvVar("reWASDCommandLine")
		RunWait '"' . reWASDCommandLine . '" clear_slot --id all --slot all', , "Hide"
}

CHANGE_Profile(Profile := "") {
	static Profiles

	if !IsSet(Profiles) {
		Profiles := Map()
		Profiles.CaseSense := false

		Profiles["ds4"] := "PS4 Remote Play (2023)\Controller\For Keyboard & Mouse.rewasd"
		Profiles["ds4 commandos - behind enemy lines"] := "PS4 Remote Play (2023)\Controller\DS4 Commandos - Behind Enemy Lines.rewasd"
		Profiles["xbox360"] := "Switch to Xbox 360\Controller\For Any Controller.rewasd"
	}

	if Profiles.Has(Profile) && (Profile != GET_SunshineProfile()) {
		if reWASDCommandLine := GET_EnvVar("reWASDCommandLine")
			RunWait '"' . reWASDCommandLine . '" apply --path "' . EnvGet("PUBLIC") . '\Documents\reWASD\Profiles\' . Profiles[Profile] . '" --id all_gamepad', , "Hide"

		FINISH_Steam()
	}
	else {
		CLEAR_Profile()

		if Profile = "steam-joystick"
			START_Steam()
	}
}
