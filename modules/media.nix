{ pkgs, ... }:
{
  home.packages = with pkgs; [
    demucs-rs
    ffmpeg
    ffmpeg-concat
    magic-wormhole-rs
    mpv
    mkvtoolnix-cli
    pirate-get
    rclone
    yt-dlp
    ytdl-nfo
  ];
}
