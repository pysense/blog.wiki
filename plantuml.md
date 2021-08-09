## Tips

在代码中插入缩放的图片

参考：[1. Use Images in Diagrams — The Hitchhiker's Guide to PlantUML documentation](https://crashedmind.github.io/PlantUMLHitchhikersGuide/PlantUMLSpriteLibraries/plantuml_sprites.html#add-images-to-a-diagram)

```
* image x0.5 : <img:http://plantuml.com/logo3.png{scale=0.5}>
----
* image x1.5 : <img:http://plantuml.com/logo3.png{scale=1.5}>
```

缩放生成的图片

参考：[General and common command to handle graphic layout in diagrams.](https://plantuml.com/zh/commons)

```puml
@startuml
scale 180*180
Bob->Alice : hello
@enduml
```