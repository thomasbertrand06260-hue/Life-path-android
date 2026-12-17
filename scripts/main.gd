extends Control

const SAVE_PATH := "user://life_path_save.json"
var age := 0
var year := 2026
var money := 0
var job := "Aucun"
var salary := 0
var housing := "Chez ma famille"
var journal: Array[String] = []

var page: VBoxContainer

func _ready() -> void:
    _load_game()
    _build_ui()

func _build_ui() -> void:
    var bg := ColorRect.new()
    bg.color = Color("#090d18")
    bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(bg)
    var scroll := ScrollContainer.new()
    scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    scroll.offset_left = 16
    scroll.offset_top = 18
    scroll.offset_right = -16
    scroll.offset_bottom = -18
    add_child(scroll)
    page = VBoxContainer.new()
    page.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    page.add_theme_constant_override("separation", 12)
    scroll.add_child(page)
    _label("LIFE PATH", 30, "#b8a4ff")
    _label("Ta vie. Tes choix. Ton histoire.", 15, "#c8cce0")
    _card("TON PERSONNAGE", "Âge : %d ans\nAnnée : %d\nArgent : %d €\nMétier : %s\nLogement : %s" % [age, year, money, job, housing])
    _button("📅  Vivre une année", _live_year)
    _label("ACTIVITÉS", 20, "#b8a4ff")
    _button("📚  Étudier", func(): _activity("Tu as consacré du temps à tes études."))
    _button("⚽  Faire du sport", func(): _activity("Tu as fait du sport et pris soin de ta santé."))
    _button("👨‍👩‍👧  Passer du temps en famille", func(): _activity("Tu as partagé un bon moment en famille."))
    _button("😴  Se reposer", func(): _activity("Tu as pris du temps pour récupérer."))
    _label("CARRIÈRE", 20, "#b8a4ff")
    _button("🔧  Devenir mécanicien — 1 900 €/mois", func(): _choose_job("Mécanicien", 1900), age >= 16)
    _button("🛒  Employé polyvalent — 1 550 €/mois", func(): _choose_job("Employé polyvalent", 1550), age >= 16)
    _button("🚚  Chauffeur — 1 850 €/mois", func(): _choose_job("Chauffeur", 1850), age >= 18)
    _label("FINANCES & LOGEMENT", 20, "#b8a4ff")
    _button("🏠  Prendre un appartement", func(): _move_out("Appartement", 1290), age >= 18 and housing == "Chez ma famille")
    _button("🏘️  Vivre en colocation", func(): _move_out("Colocation", 980), age >= 18 and housing == "Chez ma famille")
    _button("↩️  Retourner en famille", func(): _return_home(), housing != "Chez ma famille")
    _label("JOURNAL DE VIE", 20, "#b8a4ff")
    for item in journal:
        _label("• " + item, 14, "#d5d9e8")

func _label(value: String, size: int, color: String) -> void:
    var l := Label.new()
    l.text = value
    l.add_theme_font_size_override("font_size", size)
    l.add_theme_color_override("font_color", Color(color))
    l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    page.add_child(l)

func _card(title: String, body: String) -> void:
    var panel := PanelContainer.new()
    var style := StyleBoxFlat.new()
    style.bg_color = Color("#1b2236")
    style.set_corner_radius_all(14)
    panel.add_theme_stylebox_override("panel", style)
    page.add_child(panel)
    var box := VBoxContainer.new()
    box.add_theme_constant_override("separation", 8)
    panel.add_child(box)
    var heading := Label.new()
    heading.text = title
    heading.add_theme_color_override("font_color", Color("#b8a4ff"))
    box.add_child(heading)
    var text := Label.new()
    text.text = body
    text.add_theme_color_override("font_color", Color.WHITE)
    text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    box.add_child(text)

func _button(caption: String, action: Callable, enabled: bool = true) -> void:
    var b := Button.new()
    b.text = caption
    b.disabled = not enabled
    b.custom_minimum_size.y = 52
    b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    b.pressed.connect(action)
    page.add_child(b)

func _live_year() -> void:
    age += 1
    year += 1
    var income := salary * 12
    var expenses := 0
    if housing == "Appartement":
        expenses = 1290 * 12
    elif housing == "Colocation":
        expenses = 980 * 12
    money += income - expenses
    _log("Année %d : +%d € de revenus, -%d € de dépenses." % [year, income, expenses])
    _save_game()
    _refresh()

func _choose_job(name: String, monthly: int) -> void:
    job = name
    salary = monthly
    _log("Tu as commencé un emploi : %s." % name)
    _save_game()
    _refresh()

func _move_out(kind: String, cost: int) -> void:
    housing = kind
    _log("Tu as emménagé : %s. Budget estimé : %d €/mois." % [kind, cost])
    _save_game()
    _refresh()

func _return_home() -> void:
    housing = "Chez ma famille"
    _log("Tu es retourné vivre chez ta famille.")
    _save_game()
    _refresh()

func _activity(message: String) -> void:
    _log(message)
    _save_game()
    _refresh()

func _log(message: String) -> void:
    journal.push_front(message)
    if journal.size() > 12:
        journal.pop_back()

func _refresh() -> void:
    for child in get_children():
        child.queue_free()
    _build_ui()

func _save_game() -> void:
    var data := {"age": age, "year": year, "money": money, "job": job, "salary": salary, "housing": housing, "journal": journal}
    var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
    if file:
        file.store_string(JSON.stringify(data))

func _load_game() -> void:
    if not FileAccess.file_exists(SAVE_PATH):
        return
    var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
    if not file:
        return
    var parsed = JSON.parse_string(file.get_as_text())
    if parsed is Dictionary:
        age = int(parsed.get("age", 0))
        year = int(parsed.get("year", 2026))
        money = int(parsed.get("money", 0))
        job = str(parsed.get("job", "Aucun"))
        salary = int(parsed.get("salary", 0))
        housing = str(parsed.get("housing", "Chez ma famille"))
        for entry in parsed.get("journal", []):
            journal.append(str(entry))
