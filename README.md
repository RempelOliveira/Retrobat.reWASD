# Retrobat.reWASD

This is a third-party plugin that helps you use [reWASD](https://rewasd.com/) with [Retrobat](https://www.retrobat.org/) and Windows games.

The plugin applies the right reWASD profile before a game starts and restores a suitable profile after the game exits. It can also hide and restore the EmulationStation interface and start or stop Steam when needed.

## Motivation

When I started adding Windows games to Retrobat, I ran into controller compatibility problems: some games worked best with a DualShock 4, while others expected an Xbox 360 controller. I wanted a way to select the right reWASD profile automatically for each game instead of changing settings by hand.

I also found that some games behave better when EmulationStation is hidden during startup, but Retrobat's setting applies globally. This plugin makes that behavior available on a per-game basis, alongside the controller profile selection, so each game can start with the setup it needs.

## What it does

- Starts Retrobat with a clean reWASD profile setup.
- Applies a game-specific profile automatically.
- Supports separate profiles for DualShock 4, Xbox 360 and Steam input.
- Detects Sunshine's configured gamepad mode.
- Hides EmulationStation while selected games run and brings it back afterward.
- Restores the default profile when a game exits.

## Installation

1. Install reWASD and make sure it is available on Windows.
2. Place this repository inside the Retrobat `plugins` directory:

```text
Retrobat/
├── plugins/
│   └── Retrobat.reWASD/
│       ├── Scripts/
│       └── Softwares/
└── RetroBat.exe
```

3. Do not install or configure DS4Windows, HidHide, Python or NirCmd for this plugin. They are not used by this version.
4. Launch `Scripts/Start.ahk` with the bundled AutoHotkey executable:

```bat
<RETROBAT-DIRECTORY>\plugins\Retrobat.reWASD\Softwares\AutoHotkey\AutoHotkey64.exe <RETROBAT-DIRECTORY>\plugins\Retrobat.reWASD\Scripts\Start.ahk
```

You can use that command as the target of a Retrobat shortcut. Change `<RETROBAT-DIRECTORY>` to match the directory where Retrobat is installed on your computer.

## Starting Retrobat

`Scripts/Start.ahk`:

- finds `reWASDCommandLine.exe`;
- applies or clears the active reWASD profile;
- starts Retrobat;
- clears the active profile and closes the reWASD engine when Retrobat exits.

If the Windows account name is `Moonlight`, the script also logs off from Windows after Retrobat closes. To change this behavior now, edit the username in `Scripts/Start.ahk`.

## Windows games configuration

Create a `.bat` file for each Windows game and configure Retrobat to launch it. The example assumes the `.bat` file is in the game's directory under `roms/windows`, so `%~dp0..\..\..\plugins` points to the plugin directory. Adjust this relative path if your files are arranged differently.

```bat
@echo off
powershell -window hidden -command ""

"%~dp0..\..\..\plugins\Retrobat.reWASD\Softwares\AutoHotkey\AutoHotkey64.exe" "%~dp0..\..\..\plugins\Retrobat.reWASD\Scripts\Game.ahk" "<GAME-DIRECTORY>" "<GAME-EXE>" "<PROFILE>" "<INTERFACE-OPTION>" "<MENU-OPTION>" "<ADDITIONAL-PROCESS>"
```

Replace `<GAME-DIRECTORY>` with the folder containing the game executable; use `%~dp0\` if it is in the same folder as the `.bat`. For a Steam game, `<GAME-EXE>` can be a URI such as `steam://rungameid/<GAME-ID>`.

## Parameters

### Game

| Parameter | Description |
|---|---|
| `<GAME-DIRECTORY>` | Folder containing the game executable. |
| `<GAME-EXE>` | Executable name, or a Steam URI. |

### reWASD profile

| Parameter | Description |
|---|---|
| `<PROFILE>` | `ds4`, `ds4 commandos - behind enemy lines`, `xbox360`, `steam-joystick`, or a custom profile mapped in `Scripts/Profiles.ahk`. Use `""` to keep the current profile. |

### Optional behavior

| Parameter | Description |
|---|---|
| `<INTERFACE-OPTION>` | `hide-emulationstation` minimizes EmulationStation while the game runs, then restores it. |
| `<MENU-OPTION>` | `skip-menu` sends Enter after the game window opens. Use it to dismiss setup menus that some games show on startup and that require selecting Play, Start, or a similar option. |
| `<ADDITIONAL-PROCESS>` | Optional process name to monitor along with the game; multiple process names can be separated with a pipe (&#124;). Some games start one process and then switch to another. For those games, list every process they may open so the script does not think the game has already closed during startup. You may need to test which process names the game uses. |

Arguments are positional. Pass `""` for an optional parameter you want to skip when you need to provide a parameter to its right.

## Included profiles

The profiles are stored in `Softwares/reWASD/Profiles` and are applied from the reWASD command line:

- PS4 Remote Play 2023
- Xbox 360 compatibility
- Steam-oriented Xbox 360 and handheld profiles
- Switch console profiles
- Xbox Cloud Gaming
- Fortnite
- Valorant

Additional profile names can be mapped in `Scripts/Profiles.ahk`.

## Compatibility notes

- This project is designed for Windows and Retrobat.
- reWASD must be installed and its command-line executable must be available.
- The included scripts use AutoHotkey v2.
- Steam is detected automatically from registry settings or the standard Windows installation path.
- Sunshine support reads `gamepad` from its `sunshine.conf` file.

I can't guarantee that every game will work in every setup, but the plugin is designed to keep per-game and per-session configuration as small as possible.

## Donations

I haven't charging for this plugin. For me, it's a kind of hobby, and I like to contribute a few improvements and automations to help people with the same difficulties I had.

Anyway, if you feel grateful and would like to make a donation, please use the button below, it will help me to improve this plugin!

<br />

<p>
    <a href="https://www.paypal.com/donate/?business=XQSLGGZK6WKVS&no_recurring=0&item_name=Plugin+for+automatic+selection+of+joystick+profiles+to+be+used+in+Retrobat+with+ps4+joysticks&currency_code=USD">
        <img src="https://www.paypalobjects.com/en_US/i/btn/btn_donateCC_LG.gif">
    </a>
</p>
