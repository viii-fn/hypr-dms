function sdl --wraps='spotdl download --format m4a --output "{album-artist}/{album}/{track-number} - {title}.{output-ext}"'
    spotdl download $argv --format mp3 --lyrics synced genius --generate-lrc --output "{album-artist}/{album}/{track-number} - {title}.{output-ext}"
end
