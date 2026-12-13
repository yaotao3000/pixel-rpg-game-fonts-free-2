extends Control

const COLORS = [Color("ffdb83"), Color("ff7664"), Color("fcf4db"), Color("ffe64c")]
const PRESETS = ["TitleGold", "DungeonRed", "QuestBody", "CriticalYellow"]
var faces: Array = []
var fonts: Array[FontFile] = []
var selected := 0
var look := 0
var sample := Label.new()
var details := Label.new()
var entry := LineEdit.new()
var size_box := SpinBox.new()
var selectors: Array[Button] = []

func label(parent: Control, value: String, px: int, tint: Color) -> Label:
    var node := Label.new()
    node.text = value
    node.add_theme_font_size_override("font_size", px)
    node.modulate = tint
    parent.add_child(node)
    return node

func button(parent: Control, value: String, action: Callable) -> Button:
    var node := Button.new()
    node.text = value
    node.custom_minimum_size.y = 40
    node.size_flags_horizontal = SIZE_EXPAND_FILL
    node.pressed.connect(action)
    parent.add_child(node)
    return node

func _ready() -> void:
    faces = JSON.parse_string(FileAccess.get_file_as_string("res://faces.json"))
    var outer := MarginContainer.new()
    add_child(outer)
    outer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    for side in ["left", "top", "right", "bottom"]:
        outer.add_theme_constant_override("margin_" + side, 32)
    var col := VBoxContainer.new()
    outer.add_child(col)
    col.add_theme_constant_override("separation", 12)
    label(col, "SMALL HOURS    /    FontLab     +     " + str(faces.size()) + " families", 24, COLORS[0])
    var grid := GridContainer.new()
    grid.columns = 4
    col.add_child(grid)
    for i in faces.size():
        var face: Dictionary = faces[i]
        var file := FontFile.new()
        var err := file.load_dynamic_font("res://fonts/" + str(face.slug) + ".ttf")
        if err != OK or not file.has_char(215):
            push_error("Cannot load " + str(face.name))
            get_tree().quit(1)
            return
        if face.pixel:
            file.antialiasing = TextServer.FONT_ANTIALIASING_NONE
            file.hinting = TextServer.HINTING_NONE
            file.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
            file.oversampling = 1.0
        fonts.append(file)
        selectors.append(button(grid, face.name, choose.bind(i)))
    var bar := HBoxContainer.new()
    col.add_child(bar)
    label(bar, "Size (px)   ", 16, COLORS[2])
    size_box.min_value = 8
    size_box.max_value = 192
    size_box.value_changed.connect(func(_v): refresh())
    bar.add_child(size_box)
    button(bar, "1x", multiply.bind(1))
    button(bar, "2x", multiply.bind(2))
    button(bar, "3x", multiply.bind(3))
    for i in 4:
        var b := button(bar, ["Gold", "Ember", "Paper", "Crit"][i], style.bind(i))
        b.modulate = COLORS[i]
    col.add_child(details)
    details.modulate = Color("8edbcf")
    entry.placeholder_text = "Type here or clear to restore the family sample"
    entry.custom_minimum_size.y = 44
    col.add_child(entry)
    entry.text_changed.connect(func(_v): refresh())
    var panel := PanelContainer.new()
    panel.size_flags_vertical = SIZE_EXPAND_FILL
    col.add_child(panel)
    var scroll := ScrollContainer.new()
    panel.add_child(scroll)
    scroll.add_child(sample)
    sample.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    sample.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    sample.size_flags_horizontal = SIZE_EXPAND_FILL
    sample.size_flags_vertical = SIZE_EXPAND_FILL
    label(col, "Type to compare across families. Clear for examples. Scroll the preview for long lines.", 15, Color("b8c8d5"))
    choose(0)
    if "--verify" in OS.get_cmdline_user_args():
        for i in faces.size():
            selectors[i].pressed.emit()
            for n in [1, 2, 3]:
                multiply(n)
                assert(sample.label_settings.font == fonts[i])
                assert(sample.label_settings.font_size == int(faces[i].base) * n)
                assert(fonts[i].get_string_size(sample.text, HORIZONTAL_ALIGNMENT_LEFT, -1, int(size_box.value)).x > 0)
        for item in PRESETS:
            var res := load("res://presets/" + item + ".tres") as LabelSettings
            assert(res != null and res.font != null and res.font.has_char(215))
        print("Verified ", faces.size(), " faces and 4 presets")
        get_tree().quit()

func multiply(n: int) -> void:
    size_box.value = int(faces[selected].base) * n

func style(i: int) -> void:
    look = i
    refresh()

func choose(i: int) -> void:
    selected = i
    for n in selectors.size():
        selectors[n].modulate = COLORS[0] if i == n else Color.WHITE
    look = int(faces[i].look)
    multiply(2 if faces[i].pixel else 1)
    refresh()

func refresh() -> void:
    var face: Dictionary = faces[selected]
    details.text = "%s    /    %s    /    %d px base    /    %s" % [face.name, face.usage, face.base, face.casing]
    var settings := LabelSettings.new()
    settings.font = fonts[selected]
    settings.font_size = int(size_box.value)
    settings.font_color = COLORS[look]
    settings.outline_color = Color("0a0e19")
    settings.outline_size = 0 if face.pixel else (2 if look == 2 else 5)
    settings.shadow_size = 0 if face.pixel else 2
    settings.shadow_offset = Vector2(1, 3)
    settings.shadow_color = Color("090816")
    sample.label_settings = settings
    sample.text = face.example + "\n0123456789 +×!?" if entry.text.is_empty() else entry.text
