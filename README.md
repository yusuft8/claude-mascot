[English](README.md) · [Türkçe](README.tr.md)

# Claude Mascot

A desktop anime mascot for **Claude Code** on Windows. It sits on your screen and celebrates every time Claude Code finishes a response. 21 characters, each with carrying and celebration animations.

> Looking for the Codex / ChatGPT version? See [chatgpt-mascot](https://github.com/yusuft8/chatgpt-mascot).

## Install

### [Download — ZIP](https://github.com/yusuft8/claude-mascot/archive/refs/heads/main.zip)

1. Download the ZIP and choose **Extract All**.
2. Open the extracted **claude-mascot-main** folder and double-click **Install-Claude.cmd**.
3. Double-click **Start-Mascot.cmd** to open the mascot.
4. Restart Claude Code.

The installer works offline. It does three things:

- Copies the characters to `%LOCALAPPDATA%\AnimeMascot\pets`.
- Copies the mascot window to `%LOCALAPPDATA%\AnimeMascot`.
- Adds a `Stop` hook to `%USERPROFILE%\.claude\settings.json`. Your existing settings and hooks are kept, and a backup of the file is saved next to it.

## Usage

- **Right-click** the mascot to pick another character or close it.
- **Drag** it to move it; it plays the carrying animation while you drag.
- When Claude Code finishes a response, the mascot celebrates for a few seconds. The mascot window must be open to see this.

## Anime Mascot Studio

The Studio window opens with the mascot. You can also open it by right-clicking the mascot and choosing **Anime Mascot Studio**. In the Studio you can:

- Pick the desktop character. Your choice is remembered next time.
- Turn the notification sound on or off. When it is on, a chime plays when Claude Code finishes.
- Choose your own sound (a PCM WAV file up to 10 MB), listen to it, or go back to the default chime.
- Listen to installed [Kaiwen Notify](https://github.com/ImtheKaiwen/kaiwen-notify) hooks.
- Preview the celebration animation.

Settings are saved in `%LOCALAPPDATA%\AnimeMascot\studio.json`.

## Updating

Download the latest ZIP and run **Install-Claude.cmd** again. Previous character files are backed up in `%LOCALAPPDATA%\AnimeMascot\pet-backups`.

## Characters

| Character | Series | Carry preview |
| --- | --- | --- |
| **Sora** | Original | [GIF](assets/carry/gif/sora.gif) |
| **Roxy Migurdia** | *Mushoku Tensei* | [GIF](assets/carry/gif/roxy.gif) |
| **Sylphiette** | *Mushoku Tensei* | [GIF](assets/carry/gif/sylphiette.gif) |
| **Eris Boreas Greyrat** | *Mushoku Tensei* | [GIF](assets/carry/gif/eris.gif) |
| **Shinobu Kocho** | *Demon Slayer* | [GIF](assets/carry/gif/shinobu.gif) |
| **Kanao Tsuyuri** | *Demon Slayer* | [GIF](assets/carry/gif/kanao.gif) |
| **Nezuko Kamado** | *Demon Slayer* | [GIF](assets/carry/gif/nezuko.gif) |
| **Kanae Kocho** | *Demon Slayer* | [GIF](assets/carry/gif/kanae.gif) |
| **Suma** | *Demon Slayer* | [GIF](assets/carry/gif/suma.gif) |
| **Makio** | *Demon Slayer* | [GIF](assets/carry/gif/makio.gif) |
| **Mitsuri Kanroji** | *Demon Slayer* | [GIF](assets/carry/gif/mitsuri.gif) |
| **Hinatsuru** | *Demon Slayer* | [GIF](assets/carry/gif/hinatsuru.gif) |
| **Umi Asanagi** | *I Made Friends with the Second Prettiest Girl in My Class* | [GIF](assets/carry/gif/umi.gif) |
| **Yuu Amami** | *I Made Friends with the Second Prettiest Girl in My Class* | [GIF](assets/carry/gif/yuu.gif) |
| **Chinatsu Kano** | *Blue Box* | [GIF](assets/carry/gif/chinatsu.gif) |
| **Yor Forger** | *Spy × Family* | [GIF](assets/carry/gif/yor.gif) |
| **Nobara Kugisaki** | *Jujutsu Kaisen* | [GIF](assets/carry/gif/nobara.gif) |
| **Cha Hae-in** | *Solo Leveling* | [GIF](assets/carry/gif/cha-hae-in.gif) |
| **Hina Chono** | *Blue Box* | [GIF](assets/carry/gif/hina.gif) |
| **Maki Zenin (Awakened)** | *Jujutsu Kaisen* | [GIF](assets/carry/gif/maki.gif) |
| **Kaoruko Waguri** | *The Fragrant Flower Blooms with Dignity* | [GIF](assets/carry/gif/kaoruko.gif) |

## About the project

An independent fan project with original and anime-inspired mascots. Character names and designs belong to their respective rights holders. Sora is an original companion.

The default notification chime comes from [Kaiwen Notify](https://github.com/ImtheKaiwen/kaiwen-notify) by ImtheKaiwen, under the MIT License (`companion/Kaiwen-LICENSE.txt`).
