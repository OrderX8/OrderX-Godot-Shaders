# OrderX Godot Shader Collection

<img src="others/icon.svg" alt="Icon" width="30%">

> [!IMPORTANT]
> This repository is currently in-development so it will be missing a lot of things. Also note that this is worked on in my freetime so it may end up not being finished at all.

<img alt="GitHub Release" src="https://img.shields.io/github/v/tag/orderx8/OrderX-Godot-Shaders?label=Project's%20Version"> <img alt="Static Badge" src="https://img.shields.io/badge/Current_Godot_Version-v4.8-blue"> <img alt="GitHub repo size" src="https://img.shields.io/github/repo-size/orderx8/OrderX-Godot-Shaders?color=green">

A small open-source Godot shader collection made by me (OrderX).

I primarily made this for myself to learn and practice Godot shader code.\
However, feel free to fork this and use it anyway you like. I hope it can help you with your own shaders!

## Guide

This entire repository is a **Godot Project** that contains the **shader** files, and the **demo scenes** to easily test them.

**General Project Structure**:
```
OrderX-Godot-Shaders/
├── demos/
│   ├── 3d_scene.tscn
│   ├── 2d_scene.tscn
│   └── assets/
│   └── ... [Assets used for demo scenes]
├── shaders/
│   ├── README.md  [Description file for the shader]
│   ├── shader_example.gdshader
│   └── shader_example2_but_uses_folder/    
        [Folders are (usually) used for shaders that have mutiple versions or presets]
│       ├── shader_example2.gdshader
|       ├── shader_example2_shared.gdshaderinc   [Code that is used by multiple shaders]
│       └── presets/     [Presets that can be used for the shader]
│           └── ...
├── others/  [Showcase assets or other assets used in project]
├── README.md
└── [etc.]
```

### Notes

- **Supported Godot Version**: These shaders are meant to work with the **lastest Godot version** (current version used displayed under title) so some shaders may not work on older versions.

- **Shared Shader Files**: Some shaders (like the `custom dissolve effect` shaders) share a `...shared.gdshaderinc` file which is ***neccsary for them to function***.

## Shaders

- [Custom Dissolve Effect](shaders/custom_dissolve_effect/README.md) (for 2D and 3D)
    - Presets: Fire Burn

> [!NOTE]
> To see what shaders are being worked on [look through the issues with the `shader progress` tag](https://github.com/OrderX8/OrderX-Godot-Shaders/issues?q=is%3Aissue+state%3Aopen+label%3Ashader-progress)

## Contributing

While this is primarly being worked on by me for practice, contributions on changes or suggestions are still appreciated! Just make an issue or pull request.

For pull requests on code changes/additions, try your best to have clean code. Great examples and guidelines can be found in the [Godot Docs](https://docs.godotengine.org/en/stable/) (eg. [GDShader Style Guide](https://docs.godotengine.org/en/stable/tutorials/shaders/shaders_style_guide.html), [GDScript Style Guide](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html)).