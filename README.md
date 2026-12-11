# Midnight in January

A custom horror-themed modpack built for a small community of friends, based on [Fear Nightfall: Remains of Chaos](https://www.curseforge.com/minecraft/modpacks/fear-nightfall/files/9389072). Powered by `packwiz` and `unsup` so everyone gets automatic mod and config updates without CurseForge third-party mod restrictions.

> **⚠️ CurseForge Users:**  
After importing the zip, open **Profile Options** and add `-javaagent:unsup.jar` to **Additional Arguments** *before* launching for the first time, otherwise mods and default keybinds will not download.

### Downloads

| Platform | ![Main Version](https://img.shields.io/badge/Main%20(Stable)-v1.0.2-brightgreen) | ![Dev Version](https://img.shields.io/badge/Dev%20(Testing)-v1.0.2-orange) |
| :--- | :--- | :--- |
| **Prism Launcher** | [Download Prism.zip](https://setzke.github.io/MIJ/zips/main/MIJ-Prism.zip) | [Download Prism.zip (Dev)](https://setzke.github.io/MIJ/zips/dev/MIJ-dev-Prism.zip) |
| **CurseForge** | [Download CurseForge.zip](https://setzke.github.io/MIJ/zips/main/MIJ-CurseForge.zip) | [Download CurseForge.zip (Dev)](https://setzke.github.io/MIJ/zips/dev/MIJ-dev-CurseForge.zip) |
| **Server** | [Download Server.zip](https://setzke.github.io/MIJ/zips/main/MIJ-Server.zip) | [Download Server.zip (Dev)](https://setzke.github.io/MIJ/zips/dev/MIJ-dev-Server.zip) |


## Changelog

### Dec 11, 2026

* Linked base modpack in description

`main` & `dev` **v1.0.2**
* Fixed MOTD duplicate message in `dev`
* Fixed `main` unsup grabbing `dev` instead of self

`main` & `dev` **v1.0.1**
* remove pre-touch from default java flags for server

<details>
<summary>Older Updates</summary>

### Dec 10, 2026
`main` & `dev` **v1.0.0**
* replaced that light block from v0.1.9 after I forgot in last update's reset
* admired the fixed waystone
* Pushed Dev to Main!

`dev` **v0.1.12**
* Found old Region + Waystones world file combo where waystone wasn't broken
* imported old data to default world, then re-fixed loot chests and ladder
* server zip updated with new world, again, to fix waystone, again. For real this time?

`dev` **v0.1.11**
* Removed butchery default config file so custom file takes
* Waystone in server house still broken. Hopefully not after this update!

### Dec 9, 2026

`dev` **v0.1.10**
* fix waystone, trial 2!
* modify waystone settings: inverse cost, can't rename others' stones
* distant horizon setting: no garbage collection warning
* streams reflowing config: no welcome message
* butchery config: turn off welcome message, add first-join book

`dev` **v0.1.9**
* MOTD update, to stand out even more.
* replaced server-icon with dev version
* adjusted ladder position in spawn house to allow leaving basement, added a light block
* Fixed waystone in spawn house that got messed up when fixing lootr chests
* dev server zip updated
* changed changelog to retroactively have dev versions

`main` & `dev` **v0.1.8**
* unsup 1.3.0 -> [v1.3-snap.272+8777a4129b](https://git.sleeping.town/exa/unsup/releases/tag/SNAPSHOT) (support to download TRMT 1.0.2)
* zips updated

### Dec 8, 2026
`dev` **v0.1.7**
* Fixed unsup dialog color that had low visibility
* Fix so mod menu is available on title screen (logo)
* Refesh dev MOTD to stand out more.
* Added JVM to Prism instances so Discord registers Minecraft is being played.
* Added better formatting to some readme changelog entries
* TRMT 1.0.1 -> 1.0.2
* Fixed lootr chests in building near spawn (weren't gold)
* Added preset config for Security Craft

`dev` **v0.1.6**
* Removed lazy default ops.json, put default world in server zip, rebalancing the lazy.

### Dec 7, 2026
`dev` **v0.1.5**
* Fixed client vs server side mod so I can join the test server

`main` & `dev` **v0.1.4**
* Forgot to add unsup.jar! Pretty important! Zips updated.

`main` & `dev` **v0.1.3**
* Add java args for server (I CAN FINALLY TEST SERVER!?)

`dev` **v0.1.2**
* Add Forge jar to server zip

`dev` **v0.1.1**
* Removed mod pack-analytics.
* Modified zips to include repo name.
* Cleaned up some files to be server-side or client-side only.
* Moved two data packs that somehow ended up in shaderpacks dir
* MIJ title screen graphic now takes you to the mod list!

`dev` **v0.1.0**
* Migrated over FN-MIJ to MIJ/dev. Untested. May still have packwiz configs to iron out.

### Dec 6, 2026
* Initial release!

</details>
