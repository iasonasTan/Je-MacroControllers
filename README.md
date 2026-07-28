# Je Macro Controllers

Lightweight Linux daemons that turn any input device into a programmable macro controller. They exclusively grab the device from the OS and executes shell commands in response to key events.

In this repository, there are two implementations, a Clang and a Dlang.
However, the Clang implementation is unsafe and archived but it works.

There's a `README.md` for each implementation in their root folders.

**WARNING:** The device you enter won't be able to send events to other apps of your computer.
If you use the wrong device, you may lose control over your computer until you restart.
**Be careful with which device you use**, allways check them using `evtest` or the app's `evtest` alternative before starting service.
But if you didn't add the app on startup apps, after a restart the device will be free again.