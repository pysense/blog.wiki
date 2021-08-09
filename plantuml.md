PlantUML 是一个开源项目，支持快速绘制 UML 图形，同时还支持甘特图、思维导图等非 UML 图形，其通过简单直观的语言来定义这些示意图。

- https://plantuml.com/zh/

## 在线编辑器

- [PlantUML Web Server](http://www.plantuml.com/plantuml/uml/SyfFKj2rKt3CoKnELR1Io4ZDoSa70000) 官方提供
- [Online Plant UML Editor](http://sujoyu.github.io/plantuml-previewer/) 支持快捷键提交，支持历史记录
- [PlantText UML Editor](https://www.planttext.com/) 包含大量示例
- [PlantUML Editor](https://plantuml-editor.kkeisuke.com/) 功能全面，同样支持快捷键提交，包含部分示例

## Tips

### 在代码中插入缩放的图片

参考：[1. Use Images in Diagrams — The Hitchhiker's Guide to PlantUML documentation](https://crashedmind.github.io/PlantUMLHitchhikersGuide/PlantUMLSpriteLibraries/plantuml_sprites.html#add-images-to-a-diagram)

```puml
note right
* image x0.5 : <img:http://plantuml.com/logo3.png{scale=0.5}>
----
* image x1.5 : <img:http://plantuml.com/logo3.png{scale=1.5}>
end note
```

### 缩放生成的图片

参考：[General and common command to handle graphic layout in diagrams.](https://plantuml.com/zh/commons)

```puml
@startuml
scale 180*180
Bob->Alice : hello
@enduml
```

### 主题

参考：[Customize your diagrams with themes](https://plantuml.com/zh/theme)

```puml
@startuml
!theme spacelab
a -> b
b -> c
@enduml
```

### 内建函数

参考：[https://plantuml.com/zh/preprocessing#291cabbe982ff775](https://plantuml.com/zh/preprocessing#291cabbe982ff775)

```puml
note right
当前日期为：%date("yyyy-MM-dd")
end note
```