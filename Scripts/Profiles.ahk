#Include Vars.ahk
#Include Steam.ahk

CHANGE_Profile(Profile := "") {
	reWASDCommandLine := GET_EnvVar("reWASDCommandLine")

	if Profile {
		if Profile = "steam-joystick" {
			START_Steam()
		}
		else {
			switch Profile {
			  case "ds4":
				ProfileFile := "PS4 Remote Play (2023)\Controller\For Keyboard & Mouse.rewasd"
			  case "DS4 Commandos - Behind Enemy Lines":
				ProfileFile := "PS4 Remote Play (2023)\Controller\" . Profile . ".rewasd"
			  case "xbox360":
				ProfileFile := "Switch to Xbox 360\Controller\For Any Controller.rewasd"
			}

			RunWait '"' . reWASDCommandLine . '"'
			. " apply --path " . '"' . "C:\Users\Public\Documents\reWASD\Profiles\" . ProfileFile . '"' . " --id all_gamepad",,"Hide"

			FINISH_Steam()
		}
	}
	else {
		RunWait '"' . reWASDCommandLine . '"'
		  . " clear_slot --id all --slot all",,"Hide"
	}
}
