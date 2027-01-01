# MaxRacer
Decompile and deobfuscation of the 2010 MAX Racer stage3d demo by AlternativaPlatform.
![Screenshot of MAX Racer running](./images/demo1.png)

## Info
TODO

## Deobfuscation method
The demo utilises multiple source-available libraries: [Alternativa3D](https://github.com/AlternativaPlatform/Alternativa3D), AlternativaPhysics, [RealtimeGameLib](https://github.com/tomkrcha/RealtimeGameLib), [AGALMiniAssembler](https://github.com/adobe/glsl2agal/blob/master/examples/Basic/com/adobe/utils/AGALMiniAssembler.as), these libraries can be matched to obfuscated versions inside the demo. The remaining identifiers were infered or ignored. Initial work was done by hand and completed by AI, all AI assisted commits are tagged with `Co-Authored-By:`.

## Build from source
This repository uses the vscode as3mxml extension, builds have been tested with both flex 4.16.1 and air 32 (the asconfig is set to air but flex also works fine). 

Just use the vscode build targets to build the game and copy assets to `/bin`, only low assets are fully present, medium and high are mostly missing.
