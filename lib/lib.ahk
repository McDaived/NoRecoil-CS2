#Requires AutoHotkey v2.0
#SingleInstance Force
scriptDir := A_ScriptDir
ConfigFile := scriptDir "\..\config\config.ini"
mouse := scriptDir "\..\config\mouse.ini"

key_M4A4 := IniRead(ConfigFile, "KeyBinds", "M4A4", "NONE")
key_M4A1 := IniRead(ConfigFile, "KeyBinds", "M4A1", "NONE")
key_Famas := IniRead(ConfigFile, "KeyBinds", "Famas", "NONE")
key_AUG := IniRead(ConfigFile, "KeyBinds", "AUG", "NONE")
key_AK := IniRead(ConfigFile, "KeyBinds", "AK", "NONE")
key_Galil := IniRead(ConfigFile, "KeyBinds", "Galil", "NONE")
key_SG := IniRead(ConfigFile, "KeyBinds", "SG", "NONE")
key_UMP := IniRead(ConfigFile, "KeyBinds", "UMP", "NONE")
key_off := IniRead(ConfigFile, "KeyBinds", "Off", "NONE")
key_exit := IniRead(ConfigFile, "KeyBinds", "exit", "NONE")
key_shoot := IniRead(mouse, "KeyBinds", "shoot", "LButton")
key_zoom := IniRead(ConfigFile, "KeyBinds", "Zoom", "NONE")
sens := IniRead(ConfigFile, "Settings", "sens", "1")
zoomsens := IniRead(ConfigFile, "Settings", "zoomsens", "1")
PauseKey := IniRead(mouse, "Controls", "PauseKey", "F12")

sens := sens + 0
zoomsens := zoomsens + 0

smoothness := 0.7
modifier := 2.52 / sens

if (PauseKey = "") {
    PauseKey := "F12"
}

ak := false
m4a1 := false
m4a4 := false
famas := false
galil := false
ump := false
aug := false
sg := false
Paused := false

SmoothMouseMove(x, y, smoothness) {
    steps := 2.6 
    stepSizeX := x / steps
    stepSizeY := y / steps
    sleepTime := 1

    Loop steps {
        x -= stepSizeX
        y -= stepSizeY
        DllCall("mouse_event", "UInt", 0x01, "Int", Round(x), "Int", Round(y))
        Sleep(sleepTime * smoothness)
    }
}

Loop {
    Sleep(1)

    if GetKeyState(PauseKey, "P") {
        Paused := !Paused
        Sleep(200)
    }

    if (!Paused) {

        if (key_AK != "NONE" && GetKeyState(key_AK)) {
            ak := true
            m4a1 := false
            m4a4 := false
            famas := false
            galil := false
            ump := false
            aug := false
            sg := false
        }

        if (key_M4A1 != "NONE" && GetKeyState(key_M4A1)) {
            m4a1 := true
            ak := false
            m4a4 := false
            famas := false
            galil := false
            ump := false
            aug := false
            sg := false
        }

        if (key_M4A4 != "NONE" && GetKeyState(key_M4A4)) {
            m4a4 := true
            ak := false
            m4a1 := false
            famas := false
            galil := false
            ump := false
            aug := false
            sg := false
        }

        if (key_Famas != "NONE" && GetKeyState(key_Famas)) {
            famas := true
            ak := false
            m4a1 := false
            m4a4 := false
            galil := false
            ump := false
            aug := false
            sg := false
        }

        if (key_Galil != "NONE" && GetKeyState(key_Galil)) {
            galil := true
            ak := false
            m4a1 := false
            m4a4 := false
            famas := false
            ump := false
            aug := false
            sg := false
        }

        if (key_exit != "NONE" && GetKeyState(key_exit)) {
            Sleep(2000)
            ExitApp()
        }

        if (key_off != "NONE" && GetKeyState(key_off)) {
            ak := false
            m4a1 := false
            m4a4 := false
            famas := false
            galil := false
            ump := false
            aug := false
            sg := false
        }

        if (key_UMP != "NONE" && GetKeyState(key_UMP)) {
            ump := true
            ak := false
            m4a1 := false
            m4a4 := false
            famas := false
            galil := false
            aug := false
            sg := false
        }

        if (key_SG != "NONE" && GetKeyState(key_SG)) {
            sg := true
            ump := false
            ak := false
            m4a1 := false
            m4a4 := false
            famas := false
            galil := false
            aug := false
        }

        if (key_AUG != "NONE" && GetKeyState(key_AUG)) {
            aug := true
            ump := false
            ak := false
            m4a1 := false
            m4a4 := false
            famas := false
            galil := false
            sg := false
        }

        if (key_shoot != "NONE" && GetKeyState(key_shoot)) {
            ;--------------------------------AK-47--------------------------------
            if ak {
                Loop {
                    DllCall("mouse_event", "UInt", 2, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(50)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }

                    SmoothMouseMove(-4 * modifier, 7 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(4 * modifier, 19 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-3 * modifier, 29 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-1 * modifier, 31 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(13 * modifier, 31 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(8 * modifier, 28 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(13 * modifier, 21 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-17 * modifier, 12 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-42 * modifier, -3 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-21 * modifier, 2 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(12 * modifier, 11 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-15 * modifier, 7 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-26 * modifier, -8 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-3 * modifier, 4 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(40 * modifier, 1 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(19 * modifier, 7 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(14 * modifier, 10 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(27 * modifier, 0 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(33 * modifier, -10 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-21 * modifier, -2 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(7 * modifier, 3 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-7 * modifier, 9 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-8 * modifier, 4 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(19 * modifier, -3 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(5 * modifier, 6 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-20 * modifier, -1 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-33 * modifier, -4 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-45 * modifier, -21 * modifier, smoothness)
                    Sleep(99)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-14 * modifier, 1 * modifier, smoothness)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    Sleep(80)
                    DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(1000)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                }
            }

            ;--------------------------------M4A1-S--------------------------------
            else if m4a1 {
                Loop {
                    DllCall("mouse_event", "UInt", 2, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(15)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }

                    SmoothMouseMove(1 * modifier, 6 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(0 * modifier, 4 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-4 * modifier, 14 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(4 * modifier, 18 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-6 * modifier, 21 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-4 * modifier, 24 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(14 * modifier, 14 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(8 * modifier, 12 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(18 * modifier, 5 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-4 * modifier, 10 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-14 * modifier, 5 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-25 * modifier, -3 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-19 * modifier, 0 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-22 * modifier, -3 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(1 * modifier, 3 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(8 * modifier, 3 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-9 * modifier, 1 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-13 * modifier, -2 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(3 * modifier, 2 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(1 * modifier, 1 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(1000)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                }
            }

            ;--------------------------------M4A4--------------------------------
            else if m4a4 {
                Loop {
                    DllCall("mouse_event", "UInt", 2, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(15)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }

                    SmoothMouseMove(2 * modifier, 7 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(0 * modifier, 9 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-6 * modifier, 16 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(7 * modifier, 21 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-9 * modifier, 23 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-5 * modifier, 27 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(16 * modifier, 15 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(11 * modifier, 13 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(22 * modifier, 5 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-4 * modifier, 11 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-18 * modifier, 6 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-30 * modifier, -4 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-24 * modifier, 0 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-25 * modifier, -6 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(0 * modifier, 4 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(8 * modifier, 4 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-11 * modifier, 1 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-13 * modifier, -2 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(2 * modifier, 2 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(33 * modifier, -1 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(10 * modifier, 6 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(27 * modifier, 3 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(10 * modifier, 2 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(11 * modifier, 0 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-12 * modifier, 0 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(6 * modifier, 5 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(4 * modifier, 5 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(3 * modifier, 1 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(4 * modifier, -1 * modifier, smoothness)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(1000)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                }
            }

            ;--------------------------------Famas--------------------------------
            else if famas {
                Loop {
                    DllCall("mouse_event", "UInt", 2, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(30)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }

                    SmoothMouseMove(-4 * modifier, 5 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(1 * modifier, 4 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-6 * modifier, 10 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-1 * modifier, 17 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(0 * modifier, 20 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(14 * modifier, 18 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(16 * modifier, 12 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-6 * modifier, 12 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-20 * modifier, 8 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-16 * modifier, 5 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-13 * modifier, 2 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(4 * modifier, 5 * modifier, smoothness)
                    Sleep(87)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(23 * modifier, 4 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(12 * modifier, 6 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(20 * modifier, -3 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(5 * modifier, 0 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(15 * modifier, 0 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(3 * modifier, 5 * modifier, smoothness)
                    Sleep(80)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-4 * modifier, 3 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-25 * modifier, -1 * modifier, smoothness)
                    Sleep(80)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-3 * modifier, 2 * modifier, smoothness)
                    Sleep(84)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(11 * modifier, 0 * modifier, smoothness)
                    Sleep(80)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(15 * modifier, -7 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(15 * modifier, -10 * modifier, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(1000)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                }
            }

            ;--------------------------------Galil--------------------------------
            else if galil {
                Loop {
                    DllCall("mouse_event", "UInt", 2, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(10)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }

                    SmoothMouseMove(4 * modifier, 4 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-2 * modifier, 5 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(6 * modifier, 10 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(12 * modifier, 15 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-1 * modifier, 21 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(2 * modifier, 24 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(6 * modifier, 16 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(11 * modifier, 10 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-4 * modifier, 14 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-22 * modifier, 8 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-30 * modifier, -3 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-29 * modifier, -13 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-9 * modifier, 8 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-12 * modifier, 2 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-7 * modifier, 1 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(0 * modifier, 1 * modifier, smoothness)
                    Sleep(50)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(4 * modifier, 7 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(25 * modifier, 7 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(14 * modifier, 4 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(25 * modifier, -3 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(31 * modifier, -9 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(6 * modifier, 3 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-12 * modifier, 3 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(13 * modifier, -1 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(10 * modifier, -1 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(16 * modifier, -4 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-9 * modifier, 5 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-32 * modifier, -5 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-24 * modifier, -3 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-15 * modifier, 5 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(6 * modifier, 8 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-14 * modifier, -3 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-24 * modifier, -14 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-13 * modifier, -1 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(1000)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                }
            }

            ;--------------------------------UMP-45--------------------------------
            else if ump {
                Loop {
                    DllCall("mouse_event", "UInt", 2, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(15)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }

                    SmoothMouseMove(-1 * modifier, 6 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-4 * modifier, 8 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-2 * modifier, 18 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-4 * modifier, 23 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-9 * modifier, 23 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-3 * modifier, 26 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(11 * modifier, 17 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-4 * modifier, 12 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(9 * modifier, 13 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(18 * modifier, 8 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(15 * modifier, 5 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-1 * modifier, 3 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(5 * modifier, 6 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(0 * modifier, 6 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(9 * modifier, -3 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(5 * modifier, -1 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-12 * modifier, 4 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-19 * modifier, 1 * modifier, smoothness)
                    Sleep(85)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-1 * modifier, -2 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(15 * modifier, -5 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(17 * modifier, -2 * modifier, smoothness)
                    Sleep(85)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-6 * modifier, 3 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-20 * modifier, -2 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-3 * modifier, -1 * modifier, smoothness)
                    Sleep(90)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(1000)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                }
            }

            ;--------------------------------AUG--------------------------------
            else if aug {
                if GetKeyState(key_zoom) {
                    zom := 1.2 / zoomsens
                } else {
                    zom := 1
                }
                Loop {
                    DllCall("mouse_event", "UInt", 2, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(30)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(5 * modifier * zom, 6 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(0 * modifier * zom, 13 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-5 * modifier * zom, 22 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-7 * modifier * zom, 26 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(5 * modifier * zom, 29 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(9 * modifier * zom, 30 * modifier * zom, smoothness)
                    Sleep(80)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(14 * modifier * zom, 21 * modifier * zom, smoothness)
                    Sleep(80)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(6 * modifier * zom, 15 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(14 * modifier * zom, 13 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-16 * modifier * zom, 11 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-5 * modifier * zom, 6 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(13 * modifier * zom, 0 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(1 * modifier * zom, 6 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-22 * modifier * zom, 5 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-38 * modifier * zom, -11 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-31 * modifier * zom, -13 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-3 * modifier * zom, 6 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-5 * modifier * zom, 5 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-9 * modifier * zom, 0 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(24 * modifier * zom, 1 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(32 * modifier * zom, 3 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(15 * modifier * zom, 6 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-5 * modifier * zom, 1 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(1000)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                }
            }

            ;--------------------------------SG 553--------------------------------
            else if sg {
                if GetKeyState(key_zoom) {
                    zom := 1.2 / zoomsens
                } else {
                    zom := 1
                }
                Loop {
                    DllCall("mouse_event", "UInt", 2, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(30)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-4 * modifier * zom, 9 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-13 * modifier * zom, 15 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-9 * modifier * zom, 25 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-6 * modifier * zom, 29 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-8 * modifier * zom, 31 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-7 * modifier * zom, 36 * modifier * zom, smoothness)
                    Sleep(80)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-20 * modifier * zom, 14 * modifier * zom, smoothness)
                    Sleep(80)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(14 * modifier * zom, 17 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-8 * modifier * zom, 12 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-15 * modifier * zom, 8 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-5 * modifier * zom, 5 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(6 * modifier * zom, 5 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-8 * modifier * zom, 6 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(2 * modifier * zom, 11 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-14 * modifier * zom, -6 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-20 * modifier * zom, -17 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-18 * modifier * zom, -9 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-8 * modifier * zom, -2 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(41 * modifier * zom, 3 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(56 * modifier * zom, -5 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(43 * modifier * zom, -1 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(18 * modifier * zom, 9 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(14 * modifier * zom, 9 * modifier * zom, smoothness)
                    Sleep(88)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(6 * modifier * zom, 7 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(21 * modifier * zom, -3 * modifier * zom, smoothness)
                    Sleep(95)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(29 * modifier * zom, -4 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-6 * modifier * zom, 8 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-15 * modifier * zom, 5 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    SmoothMouseMove(-38 * modifier * zom, -5 * modifier * zom, smoothness)
                    Sleep(89)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                    DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                    Sleep(1000)
                    if !GetKeyState(key_shoot) {
                        DllCall("mouse_event", "UInt", 4, "Int", 0, "Int", 0, "UInt", 0, "Int", 0)
                        break
                    }
                }
            }
        }
    }
}
