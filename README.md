A dynamic desktop shell for Hyprland built with Quickshell. It is very much a work in progress right now, but the goal is a shell that adapts dynamically to give you what you need at that moment. For example, the dynamic island switches to a miniplayer when media is playing, while the application launcher and wallpaper selector both morph out of the island.


https://github.com/user-attachments/assets/c5589a7f-047d-44f4-a7ae-62a31e672b53

#### Dependencies:

- skwd-wall-v2 (wallpapers wont work without that thell only show up for a second)
- cava (equalizer wont work without that)
- cliphist (clipboard wont work without)
- matugen (material 3 color generation for the shell else itll fallback to standard colors)

#### Optional but recommended:

- mpd (Music background server)
- mpc (mpd controller)
- mpdris2-rs (mpd mpris bridge so the shell picks it up as a normal player)
- rescrobbled (scrobbles mpris playback to listenbrainz or other places)
