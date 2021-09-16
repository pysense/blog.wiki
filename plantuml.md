PlantUML 是一个开源项目，使用简单易读的文本描述来绘制 UML 图形，同时还支持非 UML 图形如甘特图、思维导图等。

- https://plantuml.com/zh/

相关链接

- [https://plantuml.com/zh/creole](https://plantuml.com/zh/creole) Creole 轻量级标记语法用于格式文本，所有的图形都支持该语法
- [Choosing colors](https://plantuml.com/zh/color)
- [https://plantuml.com/zh/skinparam](https://plantuml.com/zh/skinparam) `skinparam` 命令用来改变绘图的颜色和字体

## 在线编辑器

- [PlantUML Web Server](http://www.plantuml.com/plantuml/uml/SyfFKj2rKt3CoKnELR1Io4ZDoSa70000) 官方提供
- [Online Plant UML Editor](http://sujoyu.github.io/plantuml-previewer/) 支持快捷键提交，支持历史记录
- [PlantText UML Editor](https://www.planttext.com/) 包含大量示例
- [PlantUML Editor](https://plantuml-editor.kkeisuke.com/) 功能全面，同样支持快捷键提交，包含部分示例

## Tips

### 基本语法

```puml
' 单行注释以单引号开始
/' 多行注释 '/

/'
- 消息文字可以用 \n 来换行
- 使用 note left / note right 关键词给消息添加备注
- 使用 end note 关键词给消息添加多行备注
- 使用 note left of / note right of / note over 在参与者的相对位置添加备注
    note left of A : xxx
    note over A, C #Blue : 这个备注会跨越 A 到 C 之间的所有参与者
    note over B :
        可以
        添加
        多行备注
    end note
- 使用 hnote（六边形）/ rnote（正方形）关键字改变备注框的形状
- 使用 note across 关键词在所有参与者之间添加备注
- 使用 / 对齐多个备注
    note over A : 备注1
    / note over B : 备注2
'/
```

时序图 https://plantuml.com/zh/sequence-diagram

```puml
' 让响应信息显示在箭头下面
skinparam responseMessageBelowArrow true

' 使文本居中对齐
skinparam sequenceMessageAlign center

' 使用teoz在图表中添加锚点，从而指定持续时间
!pragma teoz true

' 关键字 participant 用于声明参与者（可选），并且可改变参与者的先后顺序，关键字 as 用于重命名参与者，可使用 RGB 值或颜色名修改参与者的背景颜色
participant Alice as A #red
participant Bob   as B #B4A7E5

' -> 用于绘制两个参与者之间的信息（-> 实线箭头；--> 虚线箭头）
A -> B : How are you
B --> A : I'm fine

' {} 花括号可以定义锚点
{start} A -> B : start
{end} B --> A : end
{start} <-> {end} : 描述
```

### 设置缺省字体大小

```puml
skinparam DefaultFontSize 18
```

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