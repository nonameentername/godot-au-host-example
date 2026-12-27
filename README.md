godot-au-host-example
=====================

Simple example Godot project that uses [godot-audio-plugin-host](https://github.com/nonameentername/godot-audio-plugin-host/) and [godot-au-host](https://github.com/nonameentername/godot-au-host/) on macOS.

Currently works with Godot v4.8 stable release.

The default layout uses Apple's built-in `DLSMusicDevice` (`au://aumu/dls%20/appl`), or you can select any installed Audio Unit plugin in the **Audio Plugins** dock.

build
-----

1. Download dependencies
```
godot --headless -s package.gd install
```

2. Import godot resources
```
godot --headless --import
```
