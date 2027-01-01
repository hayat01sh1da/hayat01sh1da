# Workspace Guide

Explains how to maintain music and video files under `Music/` directory to import to iTune app for Windows.

|Extension |Category |
|:-|:-|
|`*.m4a` |Imported music files from CDs |
|`*.mp3` |Converted audio files from video files |
|`*.m4p` |Downloaded music files from iTunes/Apple Music with protections |
|`*.mp4` |Music Videos |

Handle workflows when "Organise music and video files." is given on the prompt.

## 1. Workflows

### 1-1. Directory and Filename Conventions and Windows Property Assignments

All should be `{Album Artist}/{Genre}/{Sequence Number(*1)}_{Album}/{Disc Number(*2)}/{#}_{Title}.{Extension(*3)}` in accordance with the following table.  
Assign blank to items in Windows property not shown below.

|Item |Value |Example |
|:-|:-|:-|
|Title |The original title in reference to the official discography shown in the section 2-2 |`となりでねむらせて`(B'z), `Don't Look Back in Anger`(Oasis) |
|Rating |As shown in the section 2-3 |`★`, `★★`, `★★★`, `★★★★`, `★★★★★` |
|Contributing Artist |Artist name who wrote and/or composed the song to be shown as As shown in the section 2-1(Not always agrees with Album Artist) |`Bank Band with Salyu` |
|Album Artist |Artist name who released the album including single to be shown as As shown in the section 2-1(Not always agrees with Contributing Artist) |`Bank Band` |
|Album |The original album title in reference to the official discography shown in the section 2-2 |- |
|Year |The original release year(See the section 1-3-1) |`1999` |
|# |Track number(Must be sequent except for the case in the section 1-3-2) |`1`, `2`, `3`...N |
|Genre |The original release format of the song(See the section 1-3-1) |`Single`, `c/w`, `Album`, `Mini Album`, `Best Album`, `LIVE`, `LIVE Film`, `LIVE Clip`, `LIVE Video`, `BGM`, `Radio` |

- *1: Assigned in the ascendant order by the release date
- *2: Do not create the directory if not exist. See the section 1-3-2 for the names
- *3: Keep the original one

### 1-2. iTunes Music Metadata Assignments

Treat `Corresponding` as the same item in `1-1. Directory and Filename Conventions and Windows Property Assignments`.

|Item |Value |Example |
|:-|:-|:-|
|Album Artist |Corresponding  |- |
|Album |Corresponding |- |
|Disc No. |Disc number(Must be sequent) |1, 2, 3...N |
|Track No. |Same as `#` in `1-1. Directory and Filename Conventions and Windows Property Assignments` |- |
|Name |Same as `Title` in `1-1. Directory and Filename Conventions and Windows Property Assignments` |- |
|Artist |Same as `Contributing Artist` in `1-1. Directory and Filename Conventions and Windows Property Assignments` |- |
|Genre |Corresponding |- |
|Year |Corresponding |- |
|Rating |Corresponding |- |
|Lyrics |Fill out if missing |- |

### 1-3. Detailed Rules

Items marked with † were decided by Claude and are not confirmed by the user. The others come from the user.

#### 1-3-1. Genre and Year

The folder shows the type of the release. The `Genre` tag shows how the *song* was first released, so both can differ.

|Folder |`Genre` tag |
|:-|:-|
|`Singles`, `Albums`, `Mini Albums`, `Best Albums` |See the table below |
|`LIVE` |`LIVE` |
|`LIVE Films` |`LIVE Film` |
|`LIVE Clips` |`LIVE Clip` |
|`LIVE Videos` |`LIVE Video` |
|None (`Music/{Album Artist}/{#}_{Title}.mp3`) |`BGM` or `Radio` |

|`Genre` tag |Condition |
|:-|:-|
|`Single` |First released to the public as the title track of a single, including digital singles† |
|`c/w` |First released to the public as a B-side of a single |
|`Album` |First released to the public on an original album, or on a mini album† |
|`Best Album` |First released to the public on a best album, including new versions recorded for it† |

- `Year` is the year of that first release, not the year of the album the file is in.
- A new version (rearranged, re-recorded, acoustic, etc.) counts as its own song. A remaster keeps the genre and year of the original.†
- A live recording on a best album is `LIVE`.†
- When a single and an album came out on the same day, use `Single`.†
- Leave `Year` blank when it cannot be found. Never guess.†

#### 1-3-2. Track and Disc Numbers

- Keep the gaps in track numbers when the missing tracks are not available in Apple Music. Do not renumber.
- Set `Disc No.` to `{disc} of {total}`, or `1 of 1` for a single disc.†
- Name a disc folder `Disc{N}({Official Name})` without a space when the disc has an official name, e.g. `Disc1(YOUR FAVORITE)`. Otherwise use `Disc{N}`. Do not invent names.
- Exception: `B'z/Best Albums/6_B'z The Best ULTRA Pleasure` uses `The First RUN` and `The Second RUN`.
- Volumes sold as one set are one album with discs, e.g. `やなわらばー/Best Albums/1_めぐり歌/Disc1` to `Disc8`.

#### 1-3-3. Characters

- Replace the full-width `～` (U+FF5E) and `〜` (U+301C) with the half-width `~` in file names, folder names and tags.
- Replace the curly apostrophe (U+2019) with the straight `'` in file names, folder names, albums and titles.
- Replace the curly quotation marks `“` and `”` with the straight `"` in tags. In names, `"` becomes `_`, e.g. `Disc1(_Daddy_ side)`.
- Replace the full-width `！` with the half-width `!`.
- Put a space after `!` when a word or an opening bracket follows, e.g. `Oh! クラウディア`, `!! サウナ`. Do not put one before `?`, `"`, `~` or a closing bracket, e.g. `SAVE ME!?`, `(Man!!)`.
- Use the original album name and title for remasters. Remove wording such as `(Remastered 2022)`, `- Remastered 2022`, `[2018 Remaster]` and `(2014 Remastered Album)`, and `(2023 Mix)` for The Beatles. Keep the wording that describes another version, e.g. `虹 (Album Version)`, `Supersonic (Live)`, `Cloudburst (Demo)`.
- Replace characters that Windows does not allow in names (`\ / : * ? " < > |`) with `_` in names only. Keep the original characters in tags.†
- Keep the official spacing around `,` and `(`. Adding spaces there was tried and reverted, e.g. keep `恋心(KOI-GOKORO)` and `Winter,again`.

#### 1-3-4. Rating Values

Write `Rating` as `SharedUserRating`.†

|Rating |★ |★★ |★★★ |★★★★ |★★★★★ |
|:-|:-|:-|:-|:-|:-|
|Value |1 |25 |50 |75 |99 |

### 1-4. Procedure

1. **Read**: Dump all tags, and count the files and their total size.
2. **Research**: Look up each release in this order. Record the source for each genre and year.
    1. The official website in the section 2-2. Open the page of each release and compare the track lists.
    2. MusicBrainz. It misses many Japanese singles, so do not rely on it alone when the official website has the release.
    3. iTunes Lookup API, with the catalog ID stored in the `*.m4p` file.
3. **Plan**: List every change (`old -> new`) before applying it, and check for name clashes. List the songs without direct evidence.
4. **Tag**: Write the tags before renaming, because the plan uses the current paths.
5. **Rename**: Files first, then folders from the deepest. Log every rename for undo.
6. **Verify**: Dump all tags again and compare them with the plan. The number of files must not change, and no `*_exiftool_tmp` file may remain.
7. **Report**: Tell the user what changed, what is uncertain and what was left blank.

Follow these at all times.

- Never delete a file without asking. Report possible duplicates instead.
- Writing tags to `*.m4p` is allowed. The audio data must stay identical, which `write.pl` checks.
- Ask the user to close iTunes before renaming. iTunes does not follow renamed files, and shows "!" for them. Link them again afterwards (See the section 1-6).
- When reverting, restore names from the undo log and tags from the dump taken before the change. Check first that nothing was edited since.

### 1-5. Tools

Stored in `C:\Users\binlh\Music-organise-logs\tools`. Run them in Git Bash from `C:\Users\binlh\Music`. They need ExifTool (`exiftool`). Python and ffmpeg are not installed.

|Tool |Usage |
|:-|:-|
|`read.sh` |`sh read.sh {OUTDIR}` dumps all tags to 4 JSON files |
|`write.pl` |`perl write.pl {JOBS.json} {SHARD} {NUMBER OF SHARDS} {LOG}` writes and verifies tags. Use absolute paths. Run 4 shards in parallel. The job format is at the top of the file |
|`rename.pl` |`perl rename.pl {PLAN.tsv} {UNDO.tsv}` renames files and folders and logs them. How to undo is at the top of the file |
|`itunes.ps1` |`powershell -NoProfile -ExecutionPolicy Bypass -File itunes.ps1` with `-Ids` before renaming, and `-Link` and `-Verify` after it. `-Check` lists `*.m4p` files that are not linked. The options are at the top of the file |

- Keep logs, plans and old tags in `C:\Users\binlh\Music-organise-logs`, in a folder for each task. The tools were lost for an unknown reason and written again on 2027-01-01. The log of the renames on 2026-12-26 was lost as well.
- Pass `-charset filename=utf8` to ExifTool, and give it file names through an argument file (`-@`) with a Windows path (`cygpath -w`). Japanese names break otherwise.
- ExifTool reads the album name `TRUE` (中島 美嘉) as a boolean in JSON. It is not an error.
- ExifTool cannot write tags to `*.mp3`. Back up the file before changing it in another way.

### 1-6. Import to iTunes

As of 2027-01-01, all 4,980 `*.m4p` files under `Music/` are linked in iTunes. iTunes plays the files at their current paths, so there is only one copy of each song.

- iTunes does not accept `*.m4p` files added from a folder. Link them as follows, with the Apple account signed in, the computer authorised and `iCloud Music Library` turned on.
    1. Add the album to the library from its Apple Music page and download it. The album page is `itmss://music.apple.com/jp/album/{Album ID}?app=music`. Never use the `Store` tab, which sells songs.
    2. Pair each download with the original by the catalog ID, and check that the audio data is identical.
    3. Set `Location` of the iTunes track to the original file through iTunes COM (`iTunes.Application` in PowerShell). iTunes then shows the tags of the original.
    4. Set `Rating` through iTunes COM, because iTunes does not read it from the file: ★ `20`, ★★ `40`, ★★★ `60`, ★★★★ `80`, ★★★★★ `100`.
    5. Delete the new download only after iTunes points to the original.
- After renaming or retagging linked files, use `itunes.ps1` (See the section 1-5). Otherwise iTunes shows "!".
- iTunes treats `～` and `~` as the same. To change one to the other in iTunes, set a temporary name first.
- `itunes.ps1 -Link` also sets the title and album in iTunes through a temporary name. Otherwise `iCloud Music Library` can write the old name back into the file about a minute after linking. Check again after a few minutes.
- `*.m4a` files can be added with `File > Add Folder to Library`, but iTunes may match them to Apple Music songs, and then the `*.m4p` version cannot be downloaded. This happened with 18 B'z songs, so the 652 `*.m4a` and 403 `*.mp4` files were removed from iTunes on 2027-01-01. They are kept on the disk. Ask before adding them again, and test one album first.
- Deleting a song in iTunes can also delete it from `iCloud Music Library` on all devices. Ask first.
- iTunes sometimes freezes. Back up `iTunes/iTunes Library.itl` before a large change.
- Do not operate the iTunes window while an iPhone is connected. Its page has `Restore iPhone...` on it.

Scripts and logs are in `2026-12-31_redownload` and `2027-01-01_retry` under `C:\Users\binlh\Music-organise-logs`. Check a script before reusing it, because most were written for one task.

## 2. Reference

### 2-1. Artist Names

Find any AsIs which does not agree with ToBe.

|AsIs |ToBe |
|:-|:-|
|Kazumasa Oda |小田和正 |
|Keisuke Kuwata |桑田佳祐 |
|Ken Hirai |平井堅 |
|Kiyoshi |清 |
|Masaharu Fukuyama |福山雅治 |
|Mika Nakashima |中島 美嘉 |
|Miyuki Nakajima |中島みゆき |
|Off Course |オフコース |
|Porno Graffitti |ポルノグラフィティ |
|Spitz |スピッツ |
|Tak Matsumoto |松本孝弘 |
|Tak Matsumoto & Daniel Ho |Tak Matsumoto & Daniel Ho |
|Takuro Yoshida |吉田拓郎 |
|Tokyo Ska Paradise Orchestra & Koshi Inaba |Tokyo Ska Paradise Orchestra & Koshi Inaba |
|YUZU |ゆず |
|Yanawaraba |やなわらばー |

### 2-2. Official Discography Websites

|Artist |URL |
|:-|:-|
|ASKA |https://www.fellows.tokyo/discography/ |
|B'z |https://bz-vermillion.com/discography/ |
|Bank Band |http://www.toysfactory.co.jp/artist/bankband/disco |
|Bon Jovi |https://en.wikipedia.org/wiki/Bon_Jovi_discography |
|Chage |https://chage.jp/discography/ |
|CHAGE and ASKA |https://www.universal-music.co.jp/chage-and-aska/discography/ |
|EXILE |https://exile.jp/discography/ |
|Every LIttle Thing |https://avex.jp/elt/discography/ |
|GLAY |https://www.glay.co.jp/discography/ |
|HYDE |https://www.hyde.com/discography/ |
|I WiSH |https://www.sonymusic.co.jp/artist/IWiSH/discography/ |
|JUDY AND MARY |https://www.sonymusic.co.jp/artist/JudyAndMary/discography/ |
|Ken |https://www.ken-curlyhair.com/discography/ |
|KinKi Kids |https://www.elov-label.jp/s/el/page/discography?ima=4908&tpar=J0003 |
|L'Arc~en~Ciel |https://www.larc-en-ciel.com/discography/ |
|Larry Carlton & Tak Matsumoto |http://houseofstrings.jp/disco/index.html |
|Michael Jackson |https://en.wikipedia.org/wiki/Michael_Jackson_singles_discography<br>https://en.wikipedia.org/wiki/Michael_Jackson_albums_discography |
|Mr.Children |https://www.mrchildren.jp/disco/ |
|NANA & Mika Nakashima |https://www.mikanakashima.com/discography/ |
|Noel Gallagher's High Flying Birds |https://www.noelgallagher.com/music |
|Oasis |https://oasisinet.com/music/ |
|Queen |https://www.queenonline.com/music |
|Queen & Adam Lambert |https://www.queenonline.com/music |
|RYTHEM |https://www.sonymusic.co.jp/artist/Rythem/discography/ |
|Tak Matsumoto & Daniel Ho |http://houseofstrings.jp/disco/index.html |
|The Beatles |https://www.thebeatles.com/albums |
|Tokyo Ska Paradise Orchestra & Koshi Inaba |https://www.tokyoska.net/discography/ |
|YUKI |http://www.yukiweb.net/disco/ |
|ZARD |https://www.wezard.net/discography/ |
|オフコース |https://www.universal-music.co.jp/offcourse/discography |
|スピッツ |https://spitz-web.com/discography/ |
|ポルノグラフィティ |https://www.pornograffitti.jp/disco/ |
|やなわらばー |http://www.ya-na.net/discography/ |
|ゆず |https://yuzu-official.com/contents/discography |
|中島 美嘉 |https://www.mikanakashima.com/discography/ |
|中島みゆき |https://www.miyuki.jp/discography/ |
|吉田拓郎 |https://avex.jp/takuro/discography/ |
|宇多田ヒカル |https://www.utadahikaru.jp/music/ |
|小田和正 |https://kazumasaoda.site/ |
|平井堅 |https://www.sonymusic.co.jp/artist/KenHirai/discography/ |
|松本孝弘 |http://houseofstrings.jp/disco/index.html |
|桑田佳祐 |https://southernallstars.jp/discography/artist/2/ |
|清 |https://www.kiyoshi1031.com/discography |
|福山雅治 |https://www.universal-music.co.jp/fukuyama-masaharu/discography/ |
|稲葉浩志 |https://bz-vermillion.com/discography/index.html#inaba |

### 2-3. Rating

#### 2-3-1. ★

None.

#### 2-3-2. ★★

- EXILE
- Every LIttle Thing
- KinKi Kids
- NANA & Mika Nakashima
- RYTHEM
- やなわらばー
- 中島 美嘉
- 倉木麻衣

#### 2-3-3. ★★★

- ASKA
- Bank Band
- Chage
- I WiSH
- Ken
- LUNA SEA
- Michael Jackson
- Mr.Children
- ゆず
- サザンオールスターズ
- ポルノグラフィティ
- 吉田拓郎
- 平井堅
- 柴咲コウ
- 桑田佳祐
- 清
- 福山雅治
- 織田哲郎・上杉昇

#### 2-3-4. ★★★★

- CHAGE and ASKA
- GLAY
- HYDE
- JUDY AND MARY
- Queen
- Queen & Adam Lambert
- The Beatles
- X JAPAN
- YUKI
- ZARD
- オフコース

#### 2-3-5. ★★★★★

- B'z
- Bon Jovi
- L'Arc~en~Ciel
- Larry Carlton & Tak Matsumoto
- Noel Gallagher's High Flying Birds
- Oasis
- Tak Matsumoto & Daniel Ho
- Tokyo Ska Paradise Orchestra & Koshi Inaba
- すぎやまこういち
- スピッツ
- 中島みゆき
- 宇多田ヒカル
- 小田和正
- 東宝
- 松本孝弘
- 稲葉浩志
- 読売テレビ

### 2-4. Decisions and Open Items

As of 2027-01-01.

#### 2-4-1. Official Disc Names

|Album |Disc names |
|:-|:-|
|CHAGE and ASKA `Yin&Yang` |`Yin`, `Yang` (taken from the opening tracks, not confirmed) |
|EXILE `PERFECT BEST` |`SINGLE BEST`, `SELECT BEST` |
|KinKi Kids `39` |`YOUR FAVORITE`, `KOICHI'S FAVORITE`, `TSUYOSHI'S FAVORITE` |
|Oasis `Definitely Maybe` |None, `B-Sides & Extra Tracks`, `Unreleased Demos, Out-Takes & Live Recordings` |
|ZARD `ZARD Forever Best ~25th Anniversary~` |`早春`, `初夏`, `盛夏`, `秋冬` |
|サザンオールスターズ `海のYeah!!` |`SEA SIDE`, `SUNNY SIDE` |
|サザンオールスターズ `海のOh, Yeah!!` |`"Daddy" side`, `"Mommy" side` |
|ポルノグラフィティ `NIPPONロマンスポルノ'19 ~神vs神~` |`DAY1`, `DAY2` |
|ゆず `ゆずイロハ1997-2017` |`いくつもの 日々を越えたよ 20年`, `路上から 思えば遠くへ きたもんだ`, `ハモります いつでもきみは ひとりじゃない` |
|ゆず `YUZU SPECIAL LIVE 2023 HIBIKI in K-Arena Yokohama` |`DAY1 BLUE X FUTARI`, `DAY2 RED X ALL STARS` |
|倉木麻衣 `Mai Kuraki B-Side BEST ~This is Our life~` |`Fan's Request Top10`, `Mai-K's Selection` |

#### 2-4-2. Open Items

- About 180 studio tracks have a genre without direct evidence. Check them against the official websites.
- Year is blank for 7 ポルノグラフィティ and 1 ゆず (`境界線`) live clips, 3 すぎやまこういち `*.mp3` files and CHAGE and ASKA `18_魅惑.mp3`. The last one has no rating either.
- やなわらばー `温かい手`, `花キラキラ ~海物語アレンジ~` and `羽ばたき` are `Single` based on MusicBrainz only.
- やなわらばー singles with romaji titles (e.g. `Sango`) are kept as they are.
- Lyrics have not been checked or filled in.

#### 2-4-3. Decisions

- B'z has two releases titled `B'z`. The `Album` tag of the mini album (`Mini Albums/6_B'z`) is `B'z -EP-` to tell them apart. The folder name is unchanged.
- スピッツ `Albums/18_kettle` was added on 2027-01-01. `見知らぬ糸` is `Single` 2026 and `灯を護る` is `Single` 2025. The others are `Album` 2026.
- B'z `Albums/01_B'z/01_だからその手を離して` was added on 2027-01-01. It is `Single` 1988, because the single came out on the same day as the album.
- The 14 songs by P'UNK-EN-CIEL (`BUTTERFLY` 12 to 23, `叙情詩` 02 and 04) were deleted on 2027-01-01 at the request of the user. Do not add them back. The track gaps are kept.
- Remasters were given their original names on 2027-01-01. Also shortened: `BUTTERFLY(Deluxe Edition)` to `BUTTERFLY`, `Definitely Maybe (Remastered) [Deluxe]` to `Definitely Maybe`, and `The Beatles 1962–1966 (2023 Edition) [The Red Album]` to `The Beatles 1962–1966` (`1967–1970` likewise). `DUNE 10th Anniversary Edition` keeps its name.
- ポルノグラフィティ `神vs神`: the two `04_Music Hour _ Machineguntalk _ Voi` files were deleted on 2027-01-01 with the approval of the user. They were duplicates of `04_メドレー`, which is the only track 4 on both albums.
