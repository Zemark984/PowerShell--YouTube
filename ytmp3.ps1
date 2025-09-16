param(
    [Parameter(Mandatory=$true)]
    [string]$Url
)

# Пути
$ProfilePath = "C:\Users\1\AppData\Roaming\Mozilla\Firefox\Profiles\hg1mapdf.default-release"
$YtDlp = "C:\yt-dlp\yt-dlp.exe"
$FfmpegPath = "C:\yt-dlp\ffmpeg-2025-09-10-git-c1dc2e2b7c-essentials_build\bin"


# ---------- 1. Подготовка ----------
Write-Host "⚙️ Используем встроенную функцию yt-dlp для загрузки cookies..."


# ---------- 2. Запуск yt-dlp для загрузки и конвертации ----------
Write-Host "🚀 Запуск загрузки и конвертации в MP3..." -ForegroundColor Yellow

# Аргументы для yt-dlp
$ytDlpArgs = @(
    "-x",
    "--audio-format", "mp3",
    "--ffmpeg-location", $FfmpegPath,
    "--cookies-from-browser", "firefox:$ProfilePath",
    "--user-agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Safari/537.36",
    "--retries", "10",
    "--socket-timeout", "15",
    # ИСПРАВЛЕНО: Восстановлена правильная команда --fragment-retries
    "--fragment-retries", "3",
    "--abort-on-unavailable-fragments",
    # Для чистоты вывода можно закомментировать --verbose, добавив # в начало строки
    # "--verbose", 
    $Url
)

# Запускаем yt-dlp с нашими аргументами
& $YtDlp @ytDlpArgs


# ---------- 3. Проверка результата ----------
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Загрузка и конвертация в MP3 завершены успешно!" -ForegroundColor Green
} else {
    Write-Host "❌ Ошибка на этапе загрузки или конвертации (код $LASTEXITCODE)" -ForegroundColor Red
    Write-Host "ℹ️ Если .webm файл остался, значит, ошибка произошла при конвертации в MP3." -ForegroundColor Cyan
    exit $LASTEXITCODE
}
