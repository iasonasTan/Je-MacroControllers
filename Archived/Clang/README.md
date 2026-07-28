# Macro Controller Transformer

## This is an archive.

**Use Dlang version instead.**
Basic difference between Dlang and Clang versions is that C version requires just `sudo` but D version requires just user to be in `input` group this makes the Dlang version safer.

 
## How it works
 
1. Reads the target input device path from `device.conf`
2. Opens and exclusively grabs it via `EVIOCGRAB` — the device's events are hidden from the rest of the OS
3. Listens for key press events and matches them against the mappings in `events.conf`
4. Executes the matching command as a regular user (not root) via `runuser` with the username in the `username.conf` file.

## Project structure
 
```
.
├── src/
│   ├── main.c                    # Entry point: device grab & event loop
│   ├── config/
│   │   └── config_loader.c       # Loads configuration from files
│   └── event/
│       ├── event_listener.c      # Matches keycodes to events
│       └── process_executor.c    # Runs commands as the configured user
└── build.sh                      # Build script
```
 
## Building
 
```bash
./build.sh
sudo ./bin/ctrl
```
 
This compiles all `.c` files under `src/` and outputs the binary to `bin/ctrl`.
 
Requires GCC and standard Linux headers (`linux/input.h`).
 
## Configuration
 
### `device.conf`
 
The full path to the input device. Use a stable path from `/dev/input/by-id/` or `/dev/input/by-path/` to avoid the event number changing between reboots.
 
To find the right path:
```bash
ls /dev/input/by-id/
evtest /dev/input/by-id/example-my-device
```
 
### `events.conf`
 
One mapping per line in the format `keycode=command`. The file must end with a newline.

 Example:
```
96=rofi -show drun
78=rofi -show run
74=Telegram&
77=playerctl next&
```
 
For background commands, append `&`.
 
To find the keycode of a key:
```bash
evtest /dev/input/by-id/your-device
```
 
### `username.conf`
 
The username that commands will be executed as. Since the program runs as root, this prevents GUI applications from failing due to missing `DISPLAY`/`DBUS` session.

 Example:
```
iasonas
```
 
## Running
 
The program must run as root in order to grab the device:
 
```bash
sudo ./bin/ctrl
```
 
To run it automatically on boot, use a systemd service or add it to `/etc/rc.local`.
