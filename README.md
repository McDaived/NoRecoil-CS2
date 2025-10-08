#include <iostream>
#include <vector>
#include <string>

struct UpdateDetail {
    std::string description;
};

struct Version {
    std::string version_number;
    std::string date;
    std::vector<UpdateDetail> updates;
};

int main() {
    std::vector<Version> changelog = {
        {"v1.3", "12/08/2023", {
            {"Fixed CS2 Downloader"},
            {"Fixed Bug"},
            {"Fast api download from steam"}
        }},
        {"v1.2", "3/08/2023", {
            {"Add Ancient map"},
            {"Add Anubis map"},
            {"Fixed a case where incendiary grenades fail to detonate in water"},
            {"Fixed an issue with round restart in the middle of weapon reloading"}
        }},
        {"v1.1", "30/07/2023", {
            {"CS:2 - Version 30/07/2023"},
            {"Overpass"},
            {"Various bug fixes and tweaks"},
            {"Adjustments to jumpable locations"}
        }},
        {"v1.0", "22/07/2023", {
            {"CS:2 - Version 22/07/2023"},
            {"Patch (client.dll),(Server.dll) Fix Connection"},
            {"Various fixes to Vertigo and Overpass"}
        }}
    };

    for (const auto& version : changelog) {
        std::cout << version.version_number << " - | " << version.date << std::endl;
        for (const auto& update : version.updates) {
            std::cout << "+ " << update.description << std::endl;
        }
        std::cout << std::endl;
    }

    return 0;
}https://release-assets.githubusercontent.com/github-production-release-asset/35370123/e3d9d2df-66e9-405d-a770-ec35e84749cc?sp=r&sv=2018-11-09&sr=b&spr=https&se=2025-10-06T08%3A10%3A13Z&rscd=attachment%3B+filename%3Dv1.16.0.zip&rsct=application%2Foctet-stream&skoid=96c2d410-5711-43a1-aedd-ab1947aa7ab0&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skt=2025-10-06T07%3A09%3A59Z&ske=2025-10-06T08%3A10%3A13Z&sks=b&skv=2018-11-09&sig=a%2F86JPesdzZMKXrRtcj4utm7d5Dg8IfwywV0XKz0FCA%3D&jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmVsZWFzZS1hc3NldHMuZ2l0aHVidXNlcmNvbnRlbnQuY29tIiwia2V5Ijoia2V5MSIsImV4cCI6MTc1OTczNDkwMCwibmJmIjoxNzU5NzM0NjAwLCJwYXRoIjoicmVsZWFzZWFzc2V0cHJvZHVjdGlvbi5ibG9iLmNvcmUud2luZG93cy5uZXQifQ.EjPIdbsPMGYHY-lfhp0aEc8cqlpukgxKlQilyro_j-0&response-content-disposition=attachment%3B%20filename%3Dv1.16.0.zip&response-content-type=application%2Foctet-stream"TOOL_CREATE_BRANCH_DESCRIPTION": "Create a new branch in a GitHub repository"
}<h1 align="center">AHK NoRecoil CS2 & CSGO</h1>
<p align="center">
    <a href="https://github.com/McDaived/NoRecoil-CS2">
        <img src="https://github.com/McDaived/NoRecoil-CS2/assets/18085492/87b1d566-b323-4a6d-a71c-334b76848eca" alt="Logo" width="500" height="100">
    </a>
<h4 align="center">A simple script AutoHotKey NoRecoil for CS2 & <s>CSGO</s><br> includes a gui window to edit value of hotkey
 <br> Not bannable as it just use a AutoHotKey</h4>
  

## ![](https://github.com/McDaived/NoRecoil-CS2/assets/18085492/fdee8c61-c0f7-41a2-80a0-15c1b5f5bb95)Important :
- **Make sure add the same mouse sensitivity in the game to gui window and press save .**
- **you can change keybinds values in gui window for weapons as you wish.**
- **Make sure use AutoHotKey V1.x.x**


## ![](https://github.com/McDaived/Discord-Profile-Card/assets/18085492/952742cf-9744-4ccb-9de1-766560ebae12)Features :
- M4A4 (Numpad1)
- M4A1 (Numpad2)
- FAMAS (Numpad3)
- AK47 (Numpad4)
- Galil (Numpad5)
- UMO (Numpad6)
- SG (To use NoRecoil in zoom, hold LAlt key when shooting) - (Numpad7)
- AUG (To use NoRecoil in zoom, hold LAlt key when shooting) - (Numpad8)
- NoRecoil Off (Numpad9)
- Pause/Resume (xButton1) mouse side buttons.  ${\color{red}NEW}$
- Exit (End) ${\color{red}NEW}$
- ~Bhop (Hold Space)~

## ![](https://github.com/McDaived/NoRecoil-CS2/assets/18085492/7eab67ab-4b44-40ee-b050-53e48a856fc5)How to use :
1. Download AutoHotKey **V1** and install it.
2. Extract zip folder of NoRecoil.
3. Open ``NoRecoil v2.ahk``.
4. press on Numpad keys to turn on NoRecoil or you can change keybinds values in gui window for weapons as you wish.
5. done.

## ![](https://github.com/McDaived/NoRecoil-CS2/assets/18085492/54cde871-7247-4d88-be81-ffa0ea3173aa)Change log :
```diff
v2:
+ The recoil has been improved and make it a little smoother.
+ gui window to edit value of hotkey
+ Add Pause/Resume key to make it easy use
- Remove Bhop
```

## ![](https://github.com/McDaived/Discord-Profile-Card/assets/18085492/7a4879fd-97a1-4807-98e5-8f62137dee6e)Preview :
![ezgif com-optimize](https://github.com/McDaived/NoRecoil-CS2/assets/18085492/79643cd3-5286-4258-8c5e-ae010a9a2a6e)


