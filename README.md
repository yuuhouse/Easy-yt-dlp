# easy yt-dlp

一個為猴子等級用戶設計的 Windows 下載工具。

只要執行 `Download-Videos.bat`，它會：
- 自動檢查並下載缺少的 `yt-dlp.exe`
- 啟動簡單的下載流程
- 只要貼上網址，就能開始下載
- 默認輸出為 Premiere Pro 友善的 H.264 MP4

## 使用方式

1. 將整個資料夾放到你想要的位置。
2. 用滑鼠雙擊 `Download-Videos.bat`。
3. 在提示字元後貼上影片網址。
4. 按 Enter 開始下載。

## 功能

- 自動下載 `yt-dlp.exe`（若缺少）
- 預設儲存到 `Downloads\YTDL`
- 支援 Premiere Pro 友善轉檔指令：`convert [檔案路徑]`

## 關於 yt-dlp

本工具為 [**yt-dlp/yt-dlp**](https://github.com/yt-dlp/yt-dlp) 專案提供支持。yt-dlp 是一個功能豐富、積極維護的命令行音訊/影片下載器，支援數百個網站。

easy yt-dlp 是一個簡單的包裝工具，讓非技術用戶能輕鬆使用 yt-dlp 的強大功能，無需複雜的命令行操作。

## 注意

- 若需要轉檔，請先把 `ffmpeg.exe` 放在同一個資料夾，或安裝到系統 PATH。
- `Download-Videos.ps1` 會自動建立下載資料夾。

## 未來可加功能

- MP3/音訊下載
- 影片/音訊品質選擇
- 字幕下載
- 播放清單下載
- Chrome 登入 Cookie 下載
