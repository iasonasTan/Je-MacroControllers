# Macro Controller Dransformer
(dransformer means transformer)

This program is basicaly a better implementation of 
[JeController](https://github.com/iasonasTan/MacroController-Transformer) in Dlang.

_(Again, it only works on linux)_

## Is this better than the other?
This project is the second version of `JeController`.
It has better I/O handling, better design and safer code.

While [JeController](https://github.com/iasonasTan/MacroController-Transformer) requires just sudo,
this project only needs your user to be in the *input* group.
You can execute the following command to add it yourself.
```
sudo usermod -aG input $USER
```

**WARNING:** The device you enter won't be able to send events to other apps of your computer.
If you use the wrong device, you may lose control over your computer until you restart.
**Be careful with which device you use**, allways check them using `evtest` or the app's `evtest` alternative before starting service.
But if you didn't add the app on startup apps, after a restart the device will be free again.

# Getting started
I've designed this program with just one rule: the user isn't gonna read any documentation or manuals.
So the only thing user has to do is to execute the program and it will tell him what's going wrong until he writes a valid command.