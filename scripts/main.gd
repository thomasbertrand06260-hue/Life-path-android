extends Control

const SAVE_PATH := "user://life_path_save.json"
const APP_VERSION := "2.2.0"
const LATEST_RELEASE_API := "https://api.github.com/repos/thomasbertrand06260-hue/Life-path-android/releases/latest"
const RELEASES_PAGE := "https://github.com/thomasbertrand06260-hue/Life-path-android/releases/latest"
const JOBS := [
    {"name":"Vendeur","min_age":16,"salary":1650,"study":0,"field":"Commerce"},
    {"name":"Caissier","min_age":16,"salary":1580,"study":0,"field":"Commerce"},
    {"name":"Employé de grande surface","min_age":16,"salary":1650,"study":0,"field":"Commerce"},
    {"name":"Serveur","min_age":16,"salary":1600,"study":0,"field":"Restauration"},
    {"name":"Cuisinier","min_age":18,"salary":1900,"study":1,"field":"Restauration"},
    {"name":"Boulanger","min_age":18,"salary":1950,"study":1,"field":"Artisanat"},
    {"name":"Pâtissier","min_age":18,"salary":2000,"study":1,"field":"Artisanat"},
    {"name":"Boucher","min_age":18,"salary":1950,"study":1,"field":"Artisanat"},
    {"name":"Coiffeur","min_age":18,"salary":1800,"study":1,"field":"Beauté"},
    {"name":"Esthéticien","min_age":18,"salary":1800,"study":1,"field":"Beauté"},
    {"name":"Mécanicien automobile","min_age":16,"salary":1950,"study":1,"field":"Automobile"},
    {"name":"Carrossier","min_age":18,"salary":2050,"study":1,"field":"Automobile"},
    {"name":"Mécanicien poids lourd","min_age":18,"salary":2250,"study":1,"field":"Transport"},
    {"name":"Chauffeur livreur","min_age":18,"salary":1800,"study":0,"field":"Transport"},
    {"name":"Chauffeur routier","min_age":21,"salary":2250,"study":0,"field":"Transport"},
    {"name":"Conducteur de bus","min_age":21,"salary":2100,"study":0,"field":"Transport"},
    {"name":"Préparateur de commandes","min_age":18,"salary":1750,"study":0,"field":"Logistique"},
    {"name":"Magasinier","min_age":18,"salary":1800,"study":0,"field":"Logistique"},
    {"name":"Électricien","min_age":18,"salary":2200,"study":1,"field":"Bâtiment"},
    {"name":"Plombier","min_age":18,"salary":2200,"study":1,"field":"Bâtiment"},
    {"name":"Menuisier","min_age":18,"salary":2050,"study":1,"field":"Bâtiment"},
    {"name":"Maçon","min_age":18,"salary":2050,"study":1,"field":"Bâtiment"},
    {"name":"Peintre en bâtiment","min_age":18,"salary":1950,"study":0,"field":"Bâtiment"},
    {"name":"Jardinier paysagiste","min_age":18,"salary":1850,"study":0,"field":"Espaces verts"},
    {"name":"Agent immobilier","min_age":18,"salary":2200,"study":1,"field":"Immobilier"},
    {"name":"Secrétaire","min_age":18,"salary":1850,"study":0,"field":"Administration"},
    {"name":"Comptable","min_age":20,"salary":2450,"study":2,"field":"Administration"},
    {"name":"Assistant RH","min_age":20,"salary":2250,"study":2,"field":"Administration"},
    {"name":"Policier","min_age":18,"salary":2250,"study":2,"field":"Sécurité"},
    {"name":"Pompier","min_age":18,"salary":2200,"study":1,"field":"Sécurité"},
    {"name":"Militaire","min_age":18,"salary":2050,"study":0,"field":"Défense"},
    {"name":"Aide-soignant","min_age":18,"salary":1950,"study":1,"field":"Santé"},
    {"name":"Infirmier","min_age":21,"salary":2550,"study":2,"field":"Santé"},
    {"name":"Médecin généraliste","min_age":26,"salary":5200,"study":4,"field":"Santé"},
    {"name":"Dentiste","min_age":26,"salary":5800,"study":4,"field":"Santé"},
    {"name":"Pharmacien","min_age":25,"salary":3900,"study":4,"field":"Santé"},
    {"name":"Vétérinaire","min_age":25,"salary":3700,"study":4,"field":"Santé animale"},
    {"name":"Soigneur animalier","min_age":18,"salary":1900,"study":1,"field":"Animaux"},
    {"name":"Auxiliaire vétérinaire","min_age":18,"salary":1950,"study":1,"field":"Santé animale"},
    {"name":"Éducateur canin","min_age":18,"salary":2100,"study":1,"field":"Animaux"},
    {"name":"Éleveur animalier","min_age":18,"salary":2050,"study":0,"field":"Animaux"},
    {"name":"Palefrenier","min_age":16,"salary":1750,"study":0,"field":"Équitation"},
    {"name":"Zoologiste","min_age":24,"salary":3300,"study":4,"field":"Recherche animale"},
    {"name":"Garde animalier de parc","min_age":18,"salary":2050,"study":1,"field":"Animaux"},
    {"name":"Enseignant","min_age":22,"salary":2550,"study":3,"field":"Éducation"},
    {"name":"Éducateur spécialisé","min_age":21,"salary":2250,"study":2,"field":"Social"},
    {"name":"Développeur informatique","min_age":20,"salary":3200,"study":2,"field":"Numérique"},
    {"name":"Technicien informatique","min_age":18,"salary":2350,"study":1,"field":"Numérique"},
    {"name":"Graphiste","min_age":18,"salary":2250,"study":1,"field":"Création"},
    {"name":"Community manager","min_age":18,"salary":2200,"study":1,"field":"Communication"},
    {"name":"Journaliste","min_age":21,"salary":2500,"study":2,"field":"Médias"},
    {"name":"Photographe","min_age":18,"salary":2100,"study":0,"field":"Création"},
    {"name":"Architecte","min_age":25,"salary":3900,"study":4,"field":"Architecture"},
    {"name":"Ingénieur","min_age":23,"salary":3900,"study":4,"field":"Industrie"},
    {"name":"Conducteur de travaux","min_age":23,"salary":3300,"study":3,"field":"Bâtiment"},
    {"name":"Agriculteur salarié","min_age":18,"salary":1900,"study":0,"field":"Agriculture"},
    {"name":"Ouvrier agricole","min_age":16,"salary":1650,"study":0,"field":"Agriculture"},
    {"name":"Agent d'entretien","min_age":16,"salary":1600,"study":0,"field":"Services"},
    {"name":"Aide à domicile","min_age":18,"salary":1750,"study":0,"field":"Services"},
    {"name":"Réceptionniste hôtelier","min_age":18,"salary":1800,"study":0,"field":"Tourisme"},
    {"name":"Guide touristique","min_age":20,"salary":2100,"study":1,"field":"Tourisme"},
    {"name":"Pilote de ligne","min_age":23,"salary":6500,"study":4,"field":"Aérien"},
    {"name":"Avocat","min_age":25,"salary":4300,"study":4,"field":"Juridique"},
    {"name":"Notaire","min_age":26,"salary":5200,"study":4,"field":"Juridique"},
    {"name":"Psychologue","min_age":24,"salary":2800,"study":4,"field":"Santé"},
    {"name":"Journalier événementiel","min_age":18,"salary":1750,"study":0,"field":"Événementiel"}
]
const HOUSING := [
    {"name":"Chez la famille","cost":0},
    {"name":"Colocation","cost":520},
    {"name":"Studio","cost":760},
    {"name":"Appartement","cost":1050},
    {"name":"Maison","cost":1450}
]
var age := 0
var fame := 0
var fame_followers := 0
var fame_path := "Aucun"
var year := 2026
var money := 0
var job := "Aucun"
var salary := 0
var housing := "Chez la famille"
var character_name := "Alex"
var character_gender := "Garçon"
var character_skin := "Clair"
var character_hair_style := "Court"
var character_hair_color := "Brun"
var character_eye_color := "Marron"
var character_body_type := "Moyenne"
var character_clothing_style := "Décontracté"
var character_accessory := "Aucun"
var birthplace := "France"
var family_background := "Famille modeste"
var character_created := false
var education := 0
var health := 100
var happiness := 75
var energy := 100
var nutrition := 75
var hygiene := 80
var social_need := 60
var relationship := 50
var partner := "Célibataire"
var partner_name := ""
var partner_affection := 0
var friend_names: Array = []
var mafia_rank := "Aucun"
var mafia_respect := 0
var mafia_influence := 0
var mafia_crew := 0
var mafia_heat := 0
var children := 0
var friends := 2
var car := "Aucun véhicule"
var property_filter := "Tous"
var owned_properties: Array = []
var rental_properties: Array = []
var real_estate_agency := false
var property_manager := false
var agency_level := 0
var legal_cases: Array = []
var business := ""
var business_monthly_profit := 0
var business_employees := 0
var business_associates := 0
var business_level := 1
var business_debt := 0
var pets: Array = []
var zoo_open := false
var zoo_level := 0
var zoo_animals: Array = []
var zoo_visitors := 0
var vehicle_collection: Array = []
var vehicle_museum_open := false
var museum_ticket_price := 12
var museum_visitors := 0
var flea_market_inventory: Array = []
var antique_shop_open := false
var auction_lots: Array = []
var appraisal_skill := 0
var school_establishment := "Aucun établissement"
var university_name := "Aucune université"
var education_specialty := "Général"
var monthly_cost := 0
var journal: Array = []
var career_field_filter := "Tous"
var world_economy := 100
var world_inflation := 2.0
var world_tech := 1
var world_climate := 0
var latest_world_news := "Le monde attend ses prochains grands changements."
var world_news_history: Array = []
var world_population: Array = []
var world_cities: Array = []
var active_world_event: Dictionary = {}
var family_tree: Array = []
var travel_history: Array = []
var relationship_history: Array = []
var family_heir_index := -1
var political_role := "Aucun"
var political_support := 0
var political_campaigns := 0
var criminal_record: Array = []
var prison_years := 0
var fame_sponsorships := 0
var fame_scandals := 0
var collection_items: Array = []
var visited_countries: Array = []
var travel_skill := 0
var world_event_count := 0
var last_world_event := ""
var current_city := "Laragne-Montéglin"
var city_development := 50
var city_housing_index := 100
var insurance_level := 0
var tab := "Accueil"
var page: VBoxContainer
var event_choice_selected := -1
var year_report_pending := false
var year_report_text := ""
var _action_locked := false
var _update_request_active := false

func _create_app_theme() -> Theme:
    var app_theme := Theme.new()
    var text_color := Color("#243247")
    var muted_color := Color("#64748B")
    var blue := Color("#2563EB")
    var blue_hover := Color("#1D4ED8")
    var field_bg := Color("#FFFFFF")
    var field_hover := Color("#F8FAFC")
    var border := Color("#D7E0EC")

    app_theme.set_color("font_color", "Label", text_color)
    app_theme.set_color("font_color", "Button", text_color)
    app_theme.set_color("font_hover_color", "Button", blue_hover)
    app_theme.set_color("font_pressed_color", "Button", blue_hover)
    app_theme.set_color("font_color", "OptionButton", text_color)
    app_theme.set_color("font_hover_color", "OptionButton", blue_hover)
    app_theme.set_color("font_color", "LineEdit", text_color)
    app_theme.set_color("font_placeholder_color", "LineEdit", muted_color)
    app_theme.set_color("font_color", "PopupMenu", text_color)
    app_theme.set_color("font_hover_color", "PopupMenu", Color("#FFFFFF"))

    var field := StyleBoxFlat.new()
    field.bg_color = field_bg
    field.border_color = border
    field.set_border_width_all(1)
    field.set_corner_radius_all(10)
    field.content_margin_left = 14
    field.content_margin_right = 14
    field.content_margin_top = 9
    field.content_margin_bottom = 9
    var field_hot := field.duplicate()
    field_hot.bg_color = field_hover
    field_hot.border_color = Color("#93B4EF")
    var field_focus := field.duplicate()
    field_focus.border_color = blue
    field_focus.set_border_width_all(2)

    for control_type in ["OptionButton", "LineEdit"]:
        app_theme.set_stylebox("normal", control_type, field)
        app_theme.set_stylebox("hover", control_type, field_hot)
        app_theme.set_stylebox("focus", control_type, field_focus)
        app_theme.set_stylebox("pressed", control_type, field_hot)
        app_theme.set_stylebox("disabled", control_type, field)

    var button_style := StyleBoxFlat.new()
    button_style.bg_color = blue
    button_style.set_corner_radius_all(10)
    button_style.content_margin_left = 16
    button_style.content_margin_right = 16
    button_style.content_margin_top = 10
    button_style.content_margin_bottom = 10
    var button_hover := button_style.duplicate()
    button_hover.bg_color = blue_hover
    var button_pressed := button_style.duplicate()
    button_pressed.bg_color = Color("#1E40AF")
    app_theme.set_stylebox("normal", "Button", button_style)
    app_theme.set_stylebox("hover", "Button", button_hover)
    app_theme.set_stylebox("pressed", "Button", button_pressed)
    app_theme.set_stylebox("focus", "Button", field_focus)
    app_theme.set_stylebox("disabled", "Button", field)
    app_theme.set_stylebox("panel", "PopupMenu", field)
    app_theme.set_color("font_color", "PopupMenu", text_color)
    app_theme.set_color("font_hover_color", "PopupMenu", Color("#FFFFFF"))
    app_theme.set_color("font_focus_color", "PopupMenu", Color("#FFFFFF"))
    return app_theme


func _ready() -> void:
    theme = _create_app_theme()
    _load_game()
    _ensure_world()
    if character_created:
        _build_ui()
        _check_for_updates(false)
    else:
        _build_creation_screen()


func _build_creation_screen() -> void:
    for child in get_children():
        child.queue_free()
    var bg := ColorRect.new()
    bg.color = Color("#F3F6FB")
    bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(bg)
    var scroll := ScrollContainer.new()
    scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    scroll.offset_left = 18
    scroll.offset_top = 18
    scroll.offset_right = -18
    scroll.offset_bottom = -18
    add_child(scroll)
    var box := VBoxContainer.new()
    box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    box.add_theme_constant_override("separation", 12)
    scroll.add_child(box)
    var title := Label.new()
    title.text = "LIFE PATH — CRÉATION DU PERSONNAGE"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    title.add_theme_font_size_override("font_size", 25)
    title.add_theme_color_override("font_color", Color("#2563EB"))
    box.add_child(title)
    _creation_label(box, "Prénom")
    var name_input := LineEdit.new()
    name_input.placeholder_text = "Choisis un prénom"
    name_input.custom_minimum_size.y = 48
    box.add_child(name_input)
    _creation_label(box, "Sexe")
    var gender := OptionButton.new()
    for value in ["Garçon", "Fille", "Personnalisé"]:
        gender.add_item(value)
    gender.custom_minimum_size.y = 48
    box.add_child(gender)
    _creation_label(box, "Lieu de naissance")
    var place := OptionButton.new()
    for value in ["France", "Belgique", "Suisse", "Canada", "Espagne", "Italie", "Autre pays"]:
        place.add_item(value)
    place.custom_minimum_size.y = 48
    box.add_child(place)
    _creation_label(box, "Milieu familial")
    var family := OptionButton.new()
    for value in ["Famille modeste", "Famille moyenne", "Famille aisée", "Famille très aisée"]:
        family.add_item(value)
    family.custom_minimum_size.y = 48
    box.add_child(family)
    var skin_option := _make_option(box, "Teint de peau", ["Clair", "Beige", "Mat", "Foncé"], character_skin)
    var hair_option := _make_option(box, "Coiffure", ["Très court", "Court", "Mi-long", "Long", "Bouclé", "Crépu", "Rasé"], character_hair_style)
    var hair_color_option := _make_option(box, "Couleur des cheveux", ["Noir", "Brun", "Châtain", "Blond", "Roux", "Gris", "Blanc", "Coloré"], character_hair_color)
    var eye_option := _make_option(box, "Couleur des yeux", ["Marron", "Bleu", "Vert", "Noisette", "Gris"], character_eye_color)
    var body_option := _make_option(box, "Morphologie", ["Fine", "Mince", "Moyenne", "Sportive", "Forte"], character_body_type)
    var clothes_option := _make_option(box, "Style vestimentaire", ["Décontracté", "Élégant", "Sportif", "Urbain", "Alternatif"], character_clothing_style)
    var accessory_option := _make_option(box, "Accessoire", ["Aucun", "Lunettes", "Boucles d'oreilles", "Casquette", "Chapeau"], character_accessory)
    var note := Label.new()
    note.text = "Tu commenceras à la naissance, à 0 an. Tu feras avancer les années quand tu le décideras."
    note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    note.add_theme_color_override("font_color", Color("#526174"))
    note.add_theme_font_size_override("font_size", 15)
    box.add_child(note)
    var start := Button.new()
    start.text = "COMMENCER MA VIE"
    start.custom_minimum_size.y = 56
    start.pressed.connect(func():
        character_name = name_input.text.strip_edges()
        if character_name == "":
            character_name = "Alex"
        character_gender = gender.get_item_text(gender.selected)
        birthplace = place.get_item_text(place.selected)
        family_background = family.get_item_text(family.selected)
        character_skin = skin_option.get_item_text(skin_option.selected)
        character_hair_style = hair_option.get_item_text(hair_option.selected)
        character_hair_color = hair_color_option.get_item_text(hair_color_option.selected)
        character_eye_color = eye_option.get_item_text(eye_option.selected)
        character_body_type = body_option.get_item_text(body_option.selected)
        character_clothing_style = clothes_option.get_item_text(clothes_option.selected)
        character_accessory = accessory_option.get_item_text(accessory_option.selected)
        age = 0
        year = 2026
        money = 0
        job = "Aucun"
        salary = 0
        housing = "Chez la famille"
        education = 0
        health = 100
        happiness = 75
        energy = 100
        relationship = 50
        partner = "Célibataire"
        children = 0
        friends = 0
        car = "Aucun véhicule"
        business = ""
        monthly_cost = 0
        journal.clear()
        character_created = true
        _log("Tu es né(e) en " + birthplace + " dans une " + family_background.to_lower() + ". Ton histoire commence.")
        _save_game()
        _build_ui()
    )
    box.add_child(start)

func _creation_label(parent: VBoxContainer, value: String) -> void:
    var label := Label.new()
    label.text = value
    label.add_theme_font_size_override("font_size", 16)
    label.add_theme_color_override("font_color", Color("#2563EB"))
    parent.add_child(label)


func _make_option(parent: VBoxContainer, label_text: String, choices: Array, selected_value: String) -> OptionButton:
    _creation_label(parent, label_text)
    var option := OptionButton.new()
    option.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    option.custom_minimum_size.y = 48
    var selected_index := 0
    for i in range(choices.size()):
        option.add_item(str(choices[i]))
        if str(choices[i]) == selected_value:
            selected_index = i
    option.select(selected_index)
    parent.add_child(option)
    return option


func _customize_character() -> void:
    var dialog := ConfirmationDialog.new()
    dialog.title = "Personnaliser mon personnage"
    dialog.ok_button_text = "Enregistrer"
    dialog.cancel_button_text = "Annuler"
    var content := VBoxContainer.new()
    content.add_theme_constant_override("separation", 8)
    dialog.add_child(content)
    var skin_option := _make_option(content, "Teint de peau", ["Clair", "Beige", "Mat", "Foncé"], character_skin)
    var hair_option := _make_option(content, "Coiffure", ["Très court", "Court", "Mi-long", "Long", "Bouclé", "Crépu", "Rasé"], character_hair_style)
    var hair_color_option := _make_option(content, "Couleur des cheveux", ["Noir", "Brun", "Châtain", "Blond", "Roux", "Gris", "Blanc", "Coloré"], character_hair_color)
    var eye_option := _make_option(content, "Couleur des yeux", ["Marron", "Bleu", "Vert", "Noisette", "Gris"], character_eye_color)
    var body_option := _make_option(content, "Morphologie", ["Fine", "Mince", "Moyenne", "Sportive", "Forte"], character_body_type)
    var clothes_option := _make_option(content, "Style vestimentaire", ["Décontracté", "Élégant", "Sportif", "Urbain", "Alternatif"], character_clothing_style)
    var accessory_option := _make_option(content, "Accessoire", ["Aucun", "Lunettes", "Boucles d'oreilles", "Casquette", "Chapeau"], character_accessory)
    dialog.confirmed.connect(func():
        character_skin = skin_option.get_item_text(skin_option.selected)
        character_hair_style = hair_option.get_item_text(hair_option.selected)
        character_hair_color = hair_color_option.get_item_text(hair_color_option.selected)
        character_eye_color = eye_option.get_item_text(eye_option.selected)
        character_body_type = body_option.get_item_text(body_option.selected)
        character_clothing_style = clothes_option.get_item_text(clothes_option.selected)
        character_accessory = accessory_option.get_item_text(accessory_option.selected)
        _log("Tu as changé ton apparence et ton style.")
        _save_game()
        _build_ui()
    )
    add_child(dialog)
    dialog.popup_centered(Vector2i(420, 640))


func _build_ui() -> void:
    for child in get_children():
        child.queue_free()
    var bg := ColorRect.new()
    bg.color = Color("#F3F6FB")
    bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(bg)
    var root := VBoxContainer.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    root.add_theme_constant_override("separation", 6)
    root.add_theme_constant_override("margin_left", 12)
    root.add_theme_constant_override("margin_right", 12)
    root.add_theme_constant_override("margin_top", 8)
    root.add_theme_constant_override("margin_bottom", 8)
    add_child(root)
    var header := HBoxContainer.new()
    root.add_child(header)
    var brand := Label.new()
    brand.text = "◆ LIFE PATH"
    brand.add_theme_font_size_override("font_size", 25)
    brand.add_theme_color_override("font_color", Color("#2563EB"))
    header.add_child(brand)
    var spacer := Control.new()
    spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    header.add_child(spacer)
    var date := Label.new()
    date.text = str(year) + " • " + str(age) + " ans"
    date.add_theme_color_override("font_color", Color("#243247"))
    date.add_theme_font_size_override("font_size", 15)
    header.add_child(date)
    var update_button := Button.new()
    update_button.text = "MAJ"
    update_button.custom_minimum_size = Vector2(58, 38)
    update_button.add_theme_font_size_override("font_size", 13)
    update_button.pressed.connect(_check_for_updates.bind(true))
    header.add_child(update_button)
    var subnav_scroll := ScrollContainer.new()
    subnav_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    subnav_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
    subnav_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
    subnav_scroll.custom_minimum_size.y = 48
    root.add_child(subnav_scroll)
    var subnav := HBoxContainer.new()
    subnav.add_theme_constant_override("separation", 5)
    subnav_scroll.add_child(subnav)
    var subitems: Array = []
    if tab in ["Activités", "Études", "Relations"]:
        subitems = ["Activités", "Études", "Relations"]
    elif tab in ["Carrière", "Finances"]:
        subitems = ["Carrière", "Finances"]
    elif tab in ["Patrimoine", "Monde"]:
        subitems = ["Patrimoine", "Monde"]
    elif tab == "Accueil":
        subitems = ["Accueil", "Journal"]
    else:
        subitems = ["Journal", "Accueil"]
    for item in subitems:
        var sub := Button.new()
        sub.text = str(item)
        sub.custom_minimum_size = Vector2(112, 48)
        sub.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
        sub.add_theme_font_size_override("font_size", 15)
        sub.modulate = Color("#4F91FF") if tab == item else Color("#AAB7C8")
        sub.pressed.connect(_go_to.bind(str(item)))
        subnav.add_child(sub)
    var scroll := ScrollContainer.new()
    scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
    scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
    root.add_child(scroll)
    page = VBoxContainer.new()
    page.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    page.add_theme_constant_override("separation", 9)
    scroll.add_child(page)
    match tab:
        "Accueil": _home_page()
        "Activités": _activities_page()
        "Études": _study_page()
        "Carrière": _career_page()
        "Finances": _finance_page()
        "Relations": _relations_page()
        "Patrimoine": _assets_page()
        "Monde": _world_page()
        "Journal": _journal_page()
        _: _home_page()
    var nav_panel := PanelContainer.new()
    var nav_style := StyleBoxFlat.new()
    nav_style.bg_color = Color("#1B2636")
    nav_style.set_corner_radius_all(14)
    nav_style.content_margin_left = 5
    nav_style.content_margin_right = 5
    nav_style.content_margin_top = 5
    nav_style.content_margin_bottom = 5
    nav_panel.add_theme_stylebox_override("panel", nav_style)
    root.add_child(nav_panel)
    var nav_scroll := ScrollContainer.new()
    nav_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    nav_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
    nav_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
    nav_scroll.custom_minimum_size.y = 58
    nav_panel.add_child(nav_scroll)
    var nav := HBoxContainer.new()
    nav.add_theme_constant_override("separation", 5)
    nav_scroll.add_child(nav)
    var groups := [
        {"label":"⌂\nAccueil","tab":"Accueil"},
        {"label":"♥\nVie","tab":"Activités"},
        {"label":"★\nTravail","tab":"Carrière"},
        {"label":"◆\nBiens","tab":"Patrimoine"},
        {"label":"☰\nJournal","tab":"Journal"}
    ]
    for item in groups:
        var b := Button.new()
        b.text = str(item.label).replace("\\n", "\n")
        b.custom_minimum_size = Vector2(104, 56)
        b.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
        b.autowrap_mode = TextServer.AUTOWRAP_OFF
        b.add_theme_font_size_override("font_size", 13)
        b.add_theme_color_override("font_color", Color("#FFFFFF"))
        b.add_theme_color_override("font_disabled_color", Color("#FFFFFF"))
        b.modulate = Color("#2563EB") if tab == str(item.tab) or (str(item.tab) == "Activités" and tab in ["Études", "Relations"]) or (str(item.tab) == "Carrière" and tab == "Finances") or (str(item.tab) == "Patrimoine" and tab == "Monde") else Color.WHITE
        b.pressed.connect(_go_to_group.bind(str(item.tab)))
        nav.add_child(b)
    if not active_world_event.is_empty():
        var modal_layer := CanvasLayer.new()
        modal_layer.layer = 10
        add_child(modal_layer)
        _show_world_event_modal(modal_layer)
    elif year_report_pending:
        var modal_layer := CanvasLayer.new()
        modal_layer.layer = 10
        add_child(modal_layer)
        _show_year_report_modal(modal_layer)

func _go_to_group(destination: String) -> void:
    _go_to(destination)

func _show_modal_panel(root: CanvasLayer, heading: String, description: String) -> VBoxContainer:
    var shade := ColorRect.new()
    shade.color = Color(0.05, 0.07, 0.12, 0.58)
    shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    root.add_child(shade)
    shade.z_index = 20
    var center := CenterContainer.new()
    center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    center.z_index = 21
    root.add_child(center)
    var panel := PanelContainer.new()
    panel.custom_minimum_size = Vector2(320, 0)
    panel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
    var style := StyleBoxFlat.new()
    style.bg_color = Color("#1B2636")
    style.set_corner_radius_all(20)
    style.border_color = Color("#35465D")
    style.set_border_width_all(1)
    style.content_margin_left = 18
    style.content_margin_right = 18
    style.content_margin_top = 18
    style.content_margin_bottom = 18
    panel.add_theme_stylebox_override("panel", style)
    center.add_child(panel)
    var box := VBoxContainer.new()
    box.add_theme_constant_override("separation", 12)
    panel.add_child(box)
    var title_label := Label.new()
    title_label.text = heading
    title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    title_label.add_theme_font_size_override("font_size", 21)
    title_label.add_theme_color_override("font_color", Color("#2563EB"))
    box.add_child(title_label)
    var body_label := Label.new()
    body_label.text = description
    body_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    body_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    body_label.add_theme_font_size_override("font_size", 16)
    box.add_child(body_label)
    return box

func _show_world_event_modal(root: CanvasLayer) -> void:
    var box := _show_modal_panel(root, "ÉVÉNEMENT • " + str(active_world_event.get("title", "Décision")), str(active_world_event.get("description", "")) + "\n\nChoisis une réponse, puis valide en bas.")
    var first := Button.new()
    first.text = str(active_world_event.get("a", "Choix 1"))
    first.custom_minimum_size.y = 50
    first.add_theme_font_size_override("font_size", 15)
    first.modulate = Color("#2563EB") if event_choice_selected == 0 else Color.WHITE
    first.pressed.connect(func():
        event_choice_selected = 0
        _build_ui()
    )
    box.add_child(first)
    var second := Button.new()
    second.text = str(active_world_event.get("b", "Choix 2"))
    second.custom_minimum_size.y = 50
    second.add_theme_font_size_override("font_size", 15)
    second.modulate = Color("#2563EB") if event_choice_selected == 1 else Color.WHITE
    second.pressed.connect(func():
        event_choice_selected = 1
        _build_ui()
    )
    box.add_child(second)
    var confirm := Button.new()
    confirm.text = "VALIDER MA DÉCISION"
    confirm.custom_minimum_size.y = 54
    confirm.disabled = event_choice_selected < 0
    confirm.add_theme_font_size_override("font_size", 16)
    confirm.pressed.connect(func(): _choose_world_event(event_choice_selected))
    box.add_child(confirm)

func _show_year_report_modal(root: CanvasLayer) -> void:
    var box := _show_modal_panel(root, "BILAN DE TON ANNÉE", year_report_text + "\n\nPrends connaissance de ce bilan avant de continuer.")
    var confirm := Button.new()
    confirm.text = "J'AI LU • CONTINUER"
    confirm.custom_minimum_size.y = 54
    confirm.add_theme_font_size_override("font_size", 16)
    confirm.pressed.connect(func():
        year_report_pending = false
        year_report_text = ""
        _save_game()
        _build_ui()
    )
    box.add_child(confirm)

func _go_to(destination: String) -> void:
    tab = destination
    _build_ui()

func _title(value: String) -> void:
    var l := Label.new()
    l.text = value
    l.add_theme_font_size_override("font_size", 21)
    l.add_theme_color_override("font_color", Color("#2563EB"))
    page.add_child(l)

func _label(value: String, size: int = 15, color: String = "#D2DCE9") -> void:
    var l := Label.new()
    l.text = value
    l.add_theme_font_size_override("font_size", size)
    l.add_theme_color_override("font_color", Color(color))
    l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    page.add_child(l)

func _card(heading: String, body: String) -> void:
    var panel := PanelContainer.new()
    var style := StyleBoxFlat.new()
    style.bg_color = Color("#1B2636")
    style.set_corner_radius_all(16)
    style.border_color = Color("#2D3D52")
    style.set_border_width_all(1)
    style.content_margin_left = 12
    style.content_margin_right = 12
    style.content_margin_top = 10
    style.content_margin_bottom = 10
    panel.add_theme_stylebox_override("panel", style)
    page.add_child(panel)
    var box := VBoxContainer.new()
    box.add_theme_constant_override("separation", 6)
    panel.add_child(box)
    var h := Label.new()
    h.text = heading
    h.add_theme_color_override("font_color", Color("#2563EB"))
    h.add_theme_font_size_override("font_size", 15)
    box.add_child(h)
    var body_label := Label.new()
    body_label.text = body
    body_label.add_theme_color_override("font_color", Color("#DCE5F0"))
    body_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    box.add_child(body_label)

func _button(caption: String, action: Callable, enabled: bool = true) -> void:
    var b := Button.new()
    b.text = caption
    b.disabled = not enabled
    b.custom_minimum_size = Vector2(0, 62)
    b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    b.add_theme_font_size_override("font_size", 16)
    b.add_theme_color_override("font_color", Color("#F3F6FB"))
    b.add_theme_color_override("font_disabled_color", Color("#F3F6FB"))
    b.add_theme_color_override("font_hover_color", Color("#ffffff"))
    b.add_theme_color_override("font_pressed_color", Color("#FFFFFF"))
    var normal := StyleBoxFlat.new()
    normal.bg_color = Color("#26364A")
    normal.border_color = Color("#3A4B61")
    normal.set_border_width_all(1)
    normal.set_corner_radius_all(12)
    normal.content_margin_left = 12
    normal.content_margin_right = 12
    normal.content_margin_top = 9
    normal.content_margin_bottom = 9
    var hover := normal.duplicate() as StyleBoxFlat
    hover.bg_color = Color("#304A6B")
    hover.border_color = Color("#2563EB")
    var pressed := normal.duplicate() as StyleBoxFlat
    pressed.bg_color = Color("#3B5D86")
    var disabled_style := normal.duplicate() as StyleBoxFlat
    disabled_style.bg_color = Color("#202B3A")
    disabled_style.border_color = Color("#2D3B4D")
    b.add_theme_stylebox_override("normal", normal)
    b.add_theme_stylebox_override("hover", hover)
    b.add_theme_stylebox_override("pressed", pressed)
    b.add_theme_stylebox_override("disabled", disabled_style)
    b.pressed.connect(_run_action_once.bind(action))
    page.add_child(b)


func _run_action_once(action: Callable) -> void:
    if _action_locked or not action.is_valid():
        return
    _action_locked = true
    action.call()
    call_deferred("_unlock_actions")


func _unlock_actions() -> void:
    _action_locked = false

func _avatar_stage() -> String:
    if age <= 2: return "👶 Bébé"
    if age <= 5: return "🧒 Petite enfance"
    if age <= 11: return "🧒 Enfant"
    if age <= 17: return "🧑 Adolescent"
    if age <= 39: return "🧑 Adulte"
    if age <= 59: return "🧔 Adulte mûr"
    if age <= 74: return "👴 Senior"
    return "👴 Grand âge"


func _home_page() -> void:
    _title("Ta vie, ton histoire")
    _card("TON AVATAR • " + _avatar_stage(), "Âge : %d ans\nApparence : %s • cheveux %s %s • yeux %s\nMorphologie : %s • style : %s" % [age, character_skin, character_hair_style, character_hair_color, character_eye_color, character_body_type, character_clothing_style])
    _card(character_name, "Âge : %d ans\nAnnée : %d\nÉtudes : niveau %d\nMétier : %s\nLogement : %s\nApparence : %s • cheveux %s %s • yeux %s\nMorphologie : %s • style : %s • accessoire : %s" % [age, year, education, job, housing, character_skin, character_hair_style, character_hair_color, character_eye_color, character_body_type, character_clothing_style, character_accessory])
    _card("TON ÉTAT", "Santé : %d/100   Bonheur : %d/100\nÉnergie : %d/100   Relations : %d/100" % [health, happiness, energy, relationship])
    _card("BESOINS QUOTIDIENS", "Alimentation : %d/100\nHygiène : %d/100\nVie sociale : %d/100" % [nutrition, hygiene, social_need])
    _card("SITUATION", "Argent : %s €\nRevenu mensuel : %s €\nDépenses mensuelles : %s €\nConjoint : %s   Enfants : %d" % [_money_text(money), _money_text(salary), _money_text(monthly_cost), partner, children])
    _button("⏩ Faire avancer d'une année", _live_year)
    _card("🌍 ACTUALITÉS DU MONDE — " + str(year), latest_world_news + "\nÉconomie mondiale : %d/100 • Inflation : %.1f%% • Technologie : niveau %d" % [world_economy, world_inflation, world_tech])
    _button("Personnaliser mon apparence et mon style", _customize_character)
    _button("Modifier mon prénom", _change_name)
    _label("Conseil : explore les rubriques pour construire ta vie.")

func _activities_page() -> void:
    _title("Activités et quotidien")
    _label("Tes choix influencent ton énergie, ton bonheur, ta santé et tes besoins.")
    _card("TON QUOTIDIEN", "Satiété : %d/100\nHygiène : %d/100\nBesoin de contacts : %d/100" % [nutrition, hygiene, social_need])
    _button("🥪 Préparer un repas • 8 €", _daily_meal, money >= 8)
    _button("🚿 Se laver et prendre soin de soi • gratuit", _daily_hygiene)
    _button("💬 Passer du temps avec ses proches • gratuit", _daily_social)
    _button("🛌 Faire une vraie nuit de repos", _daily_sleep)
    _button("🏃 Faire du sport  • énergie -15, santé +5", func(): _activity("Sport", -15, 5, 5))
    _button("📚 Lire et apprendre  • énergie -10, études +1", _read_book)
    _button("🎮 Se divertir  • énergie -5, bonheur +12", func(): _activity("Moment de détente", -5, 0, 12))
    _button("😴 Se reposer  • énergie +25", func(): _activity("Repos", 25, 0, 3))
    _button("🍽️ Aller au restaurant  • 35 €", func(): _spend_activity("Restaurant", 35, 10))
    _button("🌳 Sortir au parc  • gratuit", func(): _activity("Sortie au parc", -5, 0, 8))
    _button("🧑‍🤝‍🧑 Voir des amis  • 20 €", _see_friends)
    _button("🏥 Prendre soin de sa santé  • 45 €", _healthcare)
    _title("DEVENIR CÉLÈBRE")
    _card("NOTORIÉTÉ", "Statut : %s\nPopularité : %d/1000\nAbonnés : %s\nDomaine : %s" % [_fame_title(), fame, _money_text(fame_followers), fame_path])
    _label("Construis ta notoriété avec des vidéos, des castings, la musique ou le sport. La célébrité arrive progressivement : certains contenus peuvent devenir viraux.")
    _button("📱 Publier une vidéo", _fame_video, age >= 13)
    _button("🎬 Passer un casting", _fame_audition, age >= 16)
    _button("🎵 Sortir un morceau • 150 €", _fame_music, age >= 16 and money >= 150)
    _button("🏆 Participer à une compétition", _fame_competition, age >= 12)
    _button("Négocier un contrat publicitaire", _fame_sponsor, fame >= 75)
    _button("Gérer une polémique médiatique", _fame_reputation, fame_scandals > 0)
    _title("ANIMAUX DOMESTIQUES")
    _card("MES COMPAGNONS", "Animaux : %d" % pets.size())
    _button("Adopter un chien • 250 €", _adopt_pet.bind("Chien", 250), age >= 6 and money >= 250)
    _button("Adopter un chat • 180 €", _adopt_pet.bind("Chat", 180), age >= 6 and money >= 180)
    _button("Adopter un lapin • 90 €", _adopt_pet.bind("Lapin", 90), age >= 6 and money >= 90)
    _button("Adopter un cheval • 2 500 €", _adopt_pet.bind("Cheval", 2500), age >= 18 and money >= 2500)
    for pet_index in range(pets.size()):
        var pet: Dictionary = pets[pet_index]
        _card(str(pet.get("name", "Animal")) + " • " + str(pet.get("kind", "Compagnon")), "Santé : %d/100 • Bonheur : %d/100" % [int(pet.get("health", 100)), int(pet.get("happiness", 70))])
        _button("Nourrir et jouer avec " + str(pet.get("name", "mon animal")) + " • 15 €", _care_pet.bind(pet_index), money >= 15)


func _fame_title() -> String:
    if fame >= 700: return "Icône mondiale"
    if fame >= 400: return "Célébrité internationale"
    if fame >= 200: return "Star nationale"
    if fame >= 75: return "Personnalité montante"
    if fame >= 25: return "Connu localement"
    return "Anonyme"


func _gain_fame(points: int, path: String, activity: String) -> void:
    fame = clampi(fame + points, 0, 1000)
    fame_followers += randi_range(points * 8, points * 35)
    fame_path = path
    happiness = clampi(happiness + 3, 0, 100)
    _log(activity + " : +" + str(points) + " points de popularité. Statut : " + _fame_title() + ".")
    if randf() < 0.12:
        var viral_bonus := randi_range(25, 90)
        fame = clampi(fame + viral_bonus, 0, 1000)
        var new_followers := randi_range(500, 5000)
        fame_followers += new_followers
        _log("Ton contenu devient viral ! +" + str(viral_bonus) + " points de popularité et " + _money_text(new_followers) + " nouveaux abonnés.")
    _save_game()
    _build_ui()


func _fame_video() -> void:
    if age < 13: return
    energy = max(0, energy - 8)
    _gain_fame(randi_range(3, 14), "Créateur de contenu", "Tu as publié une vidéo et développé ta communauté")


func _fame_audition() -> void:
    if age < 16: return
    energy = max(0, energy - 12)
    var success := randi_range(1, 100)
    if success <= 22:
        money += randi_range(250, 1200)
        _gain_fame(randi_range(18, 38), "Cinéma et télévision", "Tu décroches un rôle dans une production remarquée")
    elif success <= 62:
        _gain_fame(randi_range(5, 12), "Cinéma et télévision", "Tu obtiens un petit rôle et gagnes de l'expérience")
    else:
        happiness = max(0, happiness - 2)
        _log("Le casting n'a pas abouti. Tu pourras retenter ta chance.")
        _save_game()
        _build_ui()


func _fame_music() -> void:
    if age < 16 or money < 150: return
    money -= 150
    energy = max(0, energy - 10)
    var points := randi_range(4, 18)
    if randf() < 0.18: points += randi_range(20, 45)
    _gain_fame(points, "Musique", "Tu as publié un nouveau morceau")


func _fame_competition() -> void:
    if age < 12: return
    energy = max(0, energy - 15)
    var result := randi_range(1, 100)
    if result <= 15:
        money += randi_range(100, 800)
        _gain_fame(randi_range(20, 42), "Sport", "Tu remportes une compétition et fais parler de toi")
    elif result <= 55:
        _gain_fame(randi_range(5, 15), "Sport", "Ta participation à une compétition attire l'attention")
    else:
        _log("Tu as participé à la compétition sans atteindre le podium. Tu gagnes de l'expérience.")
        happiness = clampi(happiness + 2, 0, 100)
        _save_game()
        _build_ui()


func _study_page() -> void:
    _title("École, études et universités")
    var stage := "Petite enfance"
    if age >= 3 and age < 6: stage = "Maternelle"
    elif age >= 6 and age < 11: stage = "École primaire"
    elif age >= 11 and age < 15: stage = "Collège"
    elif age >= 15 and age < 18: stage = "Lycée"
    elif age >= 18 and education < 2: stage = "Études supérieures possibles"
    elif education >= 2: stage = "Diplômes et qualifications"
    _card("MON PARCOURS", "Âge : %d ans\nÉtape : %s\nÉtablissement : %s\nUniversité : %s\nDiplômes : niveau %d • spécialité : %s" % [age, stage, school_establishment, university_name, education, education_specialty])
    if age >= 3 and age < 6:
        _button("École maternelle publique • gratuite", _enroll_school.bind("Maternelle publique"))
        _button("École maternelle privée • 1 200 €", _enroll_school.bind("Maternelle privée"), money >= 1200)
    elif age >= 6 and age < 11:
        _button("École primaire publique • gratuite", _enroll_school.bind("École primaire publique"))
        _button("École primaire privée • 1 800 €", _enroll_school.bind("École primaire privée"), money >= 1800)
    elif age >= 11 and age < 15:
        _button("Collège public • gratuit", _enroll_school.bind("Collège public"))
        _button("Collège privé • 2 200 €", _enroll_school.bind("Collège privé"), money >= 2200)
    elif age >= 15 and age < 18:
        _button("Lycée général public • gratuit", _enroll_school.bind("Lycée général public"))
        _button("Lycée professionnel public • gratuit", _enroll_school.bind("Lycée professionnel public"))
        _button("Lycée privé • 3 000 €", _enroll_school.bind("Lycée privé"), money >= 3000)
    elif age >= 18:
        _button("Université publique • 900 €", _enroll_university.bind("Université publique", 900, 2), money >= 900 and education < 4)
        _button("Université internationale • 4 500 €", _enroll_university.bind("Université internationale", 4500, 3), money >= 4500 and education < 4)
        _button("Grande école • 6 000 €", _enroll_university.bind("Grande école", 6000, 4), money >= 6000 and education < 4)
        _button("Université privée • 3 500 €", _enroll_university.bind("Université privée", 3500, 3), money >= 3500 and education < 4)
    _button("Étudier sérieusement  • énergie -12", _study)
    _button("Suivre une formation professionnelle  • 450 €", _training, age >= 16)
    _button("Prendre une année de pause", func(): _activity("Année de pause", 10, 0, 4))


func _enroll_school(establishment: String) -> void:
    var fee := 0
    if "priv" in establishment:
        fee = 1200 if age < 6 else (1800 if age < 11 else (2200 if age < 15 else 3000))
    if money < fee: return
    money -= fee
    school_establishment = establishment
    _log("Tu intègres : " + establishment + (". Frais d'inscription : " + str(fee) + " €." if fee > 0 else "."))
    _save_game()
    _build_ui()


func _enroll_university(name: String, fee: int, diploma_level: int) -> void:
    if age < 18 or money < fee or education >= 4: return
    money -= fee
    university_name = name
    education = mini(4, max(education, diploma_level))
    education_specialty = ["Général", "Commerce", "Sciences", "Droit", "Ingénierie"][clampi(diploma_level, 0, 4)]
    _log("Admission obtenue : " + name + ". Tu valides un diplôme de niveau " + str(education) + ".")
    _save_game()
    _build_ui()


func _career_page() -> void:
    _title("Travail, métiers et entreprises")
    _card("MA SITUATION", "Métier : %s\nSalaire net mensuel : %d €\nEntreprise personnelle : %s\nBénéfice mensuel estimé : %d €" % [job, salary, business if business != "" else "Aucune", business_monthly_profit])
    _title("EMPLOIS SALARIÉS")
    if age < 16:
        _card("PAS ENCORE L’ÂGE DE TRAVAILLER", "À %d ans, tu es encore à l’école. Les premiers emplois salariés seront accessibles à partir de 16 ans dans le jeu. Tu peux étudier, jouer et développer tes compétences." % age)
    else:
        _label("%d métiers disponibles. Choisis un secteur pour faciliter la recherche." % JOBS.size())
    var fields := ["Tous"]
    for item in JOBS:
        var field_name := str(item.field)
        if not fields.has(field_name):
            fields.append(field_name)
    var filter := OptionButton.new()
    filter.custom_minimum_size.y = 48
    filter.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    for field_name in fields:
        filter.add_item(field_name)
    filter.select(fields.find(career_field_filter) if fields.has(career_field_filter) else 0)
    filter.item_selected.connect(_on_career_filter_changed)
    page.add_child(filter)
    _button("Quitter mon emploi", _quit_job, job != "Aucun")
    var visible_jobs := 0
    for item in JOBS:
        if career_field_filter != "Tous" and str(item.field) != career_field_filter:
            continue
        visible_jobs += 1
        var eligible := age >= 16 and age >= int(item.min_age) and education >= int(item.study)
        var status := "Accessible" if eligible else ("Disponible dès 16 ans" if age < 16 else "Âge %d ans • Études niveau %d" % [int(item.min_age), int(item.study)])
        var caption := "%s\n%s • %d €/mois\n%s" % [str(item.name), str(item.field), int(item.salary), status]
        _button(caption, _choose_job.bind(item), eligible)
    _label("%d métier(s) affiché(s). Salaires estimés nets mensuels." % visible_jobs)
    _title("CRÉATION D'ENTREPRISE")
    _label("Un seul espace pour choisir ton secteur, lancer ton entreprise et la développer. Chaque projet demande un capital de départ.")
    if business != "":
        _card("TON ENTREPRISE", business + "\nBénéfice mensuel estimé : " + str(business_monthly_profit) + " €")
        _card("ÉQUIPE ET DÉVELOPPEMENT", "Niveau : %d\nEmployés : %d\nAssociés : %d\nDette professionnelle : %s €" % [business_level, business_employees, business_associates, _money_text(business_debt)])
        _button("Investir 1 000 € pour développer", _grow_business, money >= 1000)
        _button("Recruter un salarié • 500 €", _hire_employee, money >= 500 and business_employees < 30)
        _button("Faire entrer un associé • 2 000 €", _add_associate, money >= 2000 and business_associates < 3)
        _button("Former toute l'équipe • 1 200 €", _train_business_team, money >= 1200 and business_employees > 0)
        _button("Lancer une campagne marketing • 2 000 €", _business_marketing, money >= 2000)
        _button("Rembourser 1 000 € de dette", _repay_business_debt, business_debt >= 1000 and money >= 1000)
        _button("Fermer mon entreprise", _close_business)
    var ventures := [
        {"name":"Garage automobile","sector":"Automobile","capital":8000,"profit":1800},
        {"name":"Atelier mécanique poids lourds","sector":"Automobile","capital":18000,"profit":3200},
        {"name":"Carrosserie","sector":"Automobile","capital":14000,"profit":2600},
        {"name":"Concession automobile","sector":"Automobile","capital":45000,"profit":5200},
        {"name":"Entreprise de dépannage","sector":"Automobile","capital":12000,"profit":2400},
        {"name":"Boulangerie","sector":"Alimentation","capital":22000,"profit":2800},
        {"name":"Pâtisserie","sector":"Alimentation","capital":18000,"profit":2400},
        {"name":"Restaurant","sector":"Restauration","capital":30000,"profit":3500},
        {"name":"Food truck","sector":"Restauration","capital":9000,"profit":1900},
        {"name":"Café / bar","sector":"Restauration","capital":25000,"profit":2900},
        {"name":"Salon de coiffure","sector":"Beauté","capital":9000,"profit":1900},
        {"name":"Institut de beauté","sector":"Beauté","capital":12000,"profit":2100},
        {"name":"Salle de sport","sector":"Bien-être","capital":40000,"profit":4200},
        {"name":"Entreprise de plomberie","sector":"Bâtiment","capital":7000,"profit":2200},
        {"name":"Entreprise d'électricité","sector":"Bâtiment","capital":8000,"profit":2300},
        {"name":"Entreprise de maçonnerie","sector":"Bâtiment","capital":15000,"profit":3100},
        {"name":"Paysagiste","sector":"Services","capital":6500,"profit":1800},
        {"name":"Société de nettoyage","sector":"Services","capital":5000,"profit":1600},
        {"name":"Agence immobilière","sector":"Immobilier","capital":18000,"profit":3200},
        {"name":"Gestion locative","sector":"Immobilier","capital":10000,"profit":2300},
        {"name":"Entreprise de transport","sector":"Transport","capital":35000,"profit":4300},
        {"name":"Société de livraison","sector":"Transport","capital":16000,"profit":2800},
        {"name":"Auto-école","sector":"Formation","capital":18000,"profit":2600},
        {"name":"Organisme de formation","sector":"Formation","capital":12000,"profit":2400},
        {"name":"Agence informatique","sector":"Numérique","capital":7000,"profit":2600},
        {"name":"Studio de jeux vidéo","sector":"Numérique","capital":16000,"profit":3000},
        {"name":"Agence web","sector":"Communication","capital":6000,"profit":2200},
        {"name":"Agence marketing","sector":"Communication","capital":8000,"profit":2400},
        {"name":"Photographe indépendant","sector":"Création","capital":3500,"profit":1400},
        {"name":"Production audiovisuelle","sector":"Création","capital":14000,"profit":2800},
        {"name":"Cabinet comptable","sector":"Conseil","capital":12000,"profit":3500},
        {"name":"Cabinet de conseil","sector":"Conseil","capital":5000,"profit":2200},
        {"name":"Cabinet d'architecture","sector":"Conseil","capital":14000,"profit":3300},
        {"name":"Cabinet juridique","sector":"Conseil","capital":18000,"profit":4000},
        {"name":"Clinique vétérinaire","sector":"Santé","capital":55000,"profit":5200},
        {"name":"Cabinet infirmier","sector":"Santé","capital":7000,"profit":2300},
        {"name":"Pharmacie","sector":"Santé","capital":120000,"profit":8500},
        {"name":"Exploitation agricole","sector":"Agriculture","capital":60000,"profit":4200},
        {"name":"Élevage","sector":"Agriculture","capital":35000,"profit":3000},
        {"name":"Gîte touristique","sector":"Tourisme","capital":25000,"profit":2800},
        {"name":"Hôtel","sector":"Tourisme","capital":180000,"profit":12000},
        {"name":"Agence de voyages","sector":"Tourisme","capital":16000,"profit":2800},
        {"name":"Boutique de vêtements","sector":"Commerce","capital":14000,"profit":2300},
        {"name":"Épicerie","sector":"Commerce","capital":18000,"profit":2600},
        {"name":"Boutique en ligne","sector":"Commerce","capital":2500,"profit":1500},
        {"name":"Animalerie","sector":"Commerce","capital":22000,"profit":2800},
        {"name":"Centre de toilettage animalier","sector":"Animaux","capital":8500,"profit":1900},
        {"name":"Pension pour animaux","sector":"Animaux","capital":18000,"profit":2900},
        {"name":"Centre équestre","sector":"Animaux","capital":65000,"profit":4800},
        {"name":"Parc animalier privé","sector":"Loisirs animaliers","capital":180000,"profit":9500},
        {"name":"Garde d'enfants","sector":"Services","capital":4500,"profit":1600},
        {"name":"Entreprise événementielle","sector":"Événementiel","capital":9000,"profit":2400}
    ]
    for venture in ventures:
        var can_create := age >= 18 and business == "" and money >= int(venture.capital)
        var description := "%s • Capital : %s € • Bénéfice estimé : %s €/mois" % [venture.sector, _money_text(int(venture.capital)), _money_text(int(venture.profit))]
        _button(str(venture.name) + "\n" + description, _create_venture.bind(venture), can_create)

func _on_career_filter_changed(index: int) -> void:
    var fields := ["Tous"]
    for item in JOBS:
        var field_name := str(item.field)
        if not fields.has(field_name):
            fields.append(field_name)
    if index >= 0 and index < fields.size():
        career_field_filter = fields[index]
    _build_ui()

func _create_venture(venture: Dictionary) -> void:
    var capital := int(venture.capital)
    if age < 18 or money < capital or business != "":
        _log("Conditions non remplies pour créer cette entreprise.")
    else:
        money -= capital
        business = str(venture.name)
        business_monthly_profit = int(venture.profit)
        _log("Tu as créé " + business + ". Capital investi : " + str(capital) + " €. Bénéfice mensuel estimé : " + str(business_monthly_profit) + " €.")
    _save_game()
    _build_ui()

func _close_business() -> void:
    _log("Tu as fermé ton entreprise : " + business + ".")
    business = ""
    business_monthly_profit = 0
    business_employees = 0
    business_associates = 0
    business_level = 1
    business_debt = 0
    _save_game()
    _build_ui()

func _finance_page() -> void:
    _title("Banque et budget")
    _card("COMPTE BANCAIRE", "%s € disponibles\nRevenus mensuels : %s €\nDépenses mensuelles : %s €\nSolde annuel estimé : %s €" % [_money_text(money), _money_text(salary + business_monthly_profit), _money_text(monthly_cost), _money_text((salary - monthly_cost) * 12)])
    _button("Épargner 100 €", _save_100, money >= 100)
    _button("Épargner 500 €", _save_500, money >= 500)
    _button("Faire un petit achat  • 80 €", func(): _purchase("Achat personnel", 80), money >= 80)
    _button("Payer les factures / charges", _pay_bills)
    _button("Demander une aide financière à un proche", _ask_family_money, age >= 16)

func _relations_page() -> void:
    _title("Famille, amis et amour")
    _card("ENTOURAGE", "Situation : %s\nPartenaire : %s\nAffection : %d/100\nAmis proches : %d\nEnfants : %d" % [partner, partner_name if partner_name != "" else "Personne", partner_affection, friends, children])
    _button("Faire une nouvelle rencontre", _meet_someone, age >= 16 and partner == "Célibataire")
    _button("Sortie romantique", _date_partner, partner != "Célibataire")
    _button("Offrir un cadeau • 40 €", _gift_partner, partner != "Célibataire" and money >= 40)
    _button("Parler d'engagement / mariage", _commit_partner, partner != "Célibataire" and partner_affection >= 55)
    _button("Se réconcilier", _reconcile_partner, partner != "Célibataire" and partner_affection < 45)
    _button("Avoir un enfant", _have_child, age >= 20 and partner != "Célibataire" and children < 5)
    _button("Appeler ma famille", func(): _relationship_action("Appel à la famille", 5))
    _button("Aider un proche • 50 €", _help_relative, money >= 50)
    _button("Se faire de nouveaux amis", _make_friend, age >= 5)
    _button("Sortie entre amis • 60 €", _friends_outing, friends > 0 and money >= 60)
    _title("RELATIONS APPROFONDIES")
    _card("VIE AMOUREUSE", "Affection : %d/100 • Confiance : %d/100\nRuptures et réconciliations : %d" % [partner_affection, relationship, relationship_history.size()])
    _button("Organiser un grand rendez-vous • 120 €", _deep_date, partner != "Célibataire" and money >= 120)
    _button("Discuter d'un projet de vie", _relationship_project, partner != "Célibataire")
    _button("Traverser une crise de couple", _relationship_crisis, partner != "Célibataire" and partner_affection < 65)
    _title("GÉNÉRATIONS JOUABLES")
    _card("TRANSMISSION", "Enfants : %d • Membres de l'arbre familial : %d\nTu pourras transmettre ton patrimoine et poursuivre l'histoire avec un enfant adulte." % [children, family_tree.size()])
    _button("Préparer la transmission • 500 €", _prepare_heir, children > 0 and money >= 500)
    _button("Continuer avec un enfant adulte", _play_as_heir, family_tree.size() > 0 and children > 0)
    _title("MES AMIS")
    for friend in friend_names:
        _property_card_label(page, str(friend))
    _title("PARCOURS CRIMINEL — UNIVERS FICTIF")
    _card("TON STATUT", "Rang : %s\nRespect : %d/100\nInfluence : %d/100\nÉquipe : %d\nPression policière : %d/100" % [mafia_rank, mafia_respect, mafia_influence, mafia_crew, mafia_heat])
    _button("Entrer dans le milieu", _join_mafia, age >= 18 and mafia_rank == "Aucun")
    if mafia_rank != "Aucun" and mafia_rank != "Ancien membre":
        _button("Gagner du respect", _mafia_loyalty)
        _button("Développer ton réseau", _mafia_network, money >= 500)
        _button("Recruter un membre", _mafia_recruit, money >= 1000 and mafia_crew < 20)
        _button("Réduire la pression", _mafia_lay_low)
        _button("Quitter le milieu", _leave_mafia)

func _assets_page() -> void:
    _title("Logements et immobilier")
    _label("Choisis ton futur logement : du studio au château. Chaque bien possède un prix d'achat et un loyer.")
    var categories := ["Tous", "Appartements", "Maisons", "Villas", "Châteaux"]
    var row := GridContainer.new()
    row.columns = 2
    row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    row.add_theme_constant_override("h_separation", 8)
    row.add_theme_constant_override("v_separation", 8)
    page.add_child(row)
    for category in categories:
        var filter_button := Button.new()
        filter_button.text = category
        filter_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        filter_button.custom_minimum_size.y = 48
        filter_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        filter_button.add_theme_font_size_override("font_size", 13)
        filter_button.pressed.connect(func():
            property_filter = category
            _build_ui()
        )
        row.add_child(filter_button)
    _card("MON LOGEMENT", housing + "\nCharges mensuelles : " + str(monthly_cost) + " €")
    _card("MON EMPIRE IMMOBILIER", str(owned_properties.size()) + " bien(s) possédé(s) • " + str(rental_properties.size()) + " investissement(s) locatif(s)")
    var rent_total := 0
    for rental in rental_properties:
        if bool(rental.get("tenant", false)):
            rent_total += int(rental.get("rent", 0))
    _card("LOYERS POTENTIELS", _money_text(rent_total) + " €/mois avant impayés et réparations")
    for rental_index in range(rental_properties.size()):
        var rental: Dictionary = rental_properties[rental_index]
        var rental_box := VBoxContainer.new()
        page.add_child(rental_box)
        _property_card_label(rental_box, str(rental.get("name", "Bien")) + " • " + _money_text(int(rental.get("rent", 0))) + " €/mois")
        _property_card_label(rental_box, "Locataire : " + str(rental.get("tenant_name", "Aucun")) + " • " + str(rental.get("status", "Disponible")))
        _property_card_label(rental_box, "État : " + str(rental.get("condition", 100)) + "/100 • Impayés : " + _money_text(int(rental.get("arrears", 0))) + " €")
        if bool(rental.get("tenant", false)):
            var tenant_row := HBoxContainer.new()
            rental_box.add_child(tenant_row)
            var collect := Button.new()
            collect.text = "Réclamer loyer"
            collect.size_flags_horizontal = Control.SIZE_EXPAND_FILL
            collect.pressed.connect(_tenant_action.bind(rental_index, "collect"))
            tenant_row.add_child(collect)
            var talk := Button.new()
            talk.text = "Dialoguer"
            talk.size_flags_horizontal = Control.SIZE_EXPAND_FILL
            talk.pressed.connect(_tenant_action.bind(rental_index, "talk"))
            tenant_row.add_child(talk)
            var repair := Button.new()
            repair.text = "Réparer • 300 €"
            repair.size_flags_horizontal = Control.SIZE_EXPAND_FILL
            repair.disabled = money < 300
            repair.pressed.connect(_tenant_action.bind(rental_index, "repair"))
            tenant_row.add_child(repair)
        else:
            var find_tenant := Button.new()
            find_tenant.text = "Trouver un locataire"
            find_tenant.pressed.connect(_tenant_action.bind(rental_index, "tenant"))
            rental_box.add_child(find_tenant)
    _title("GARAGE ET COLLECTION AUTOMOBILE")
    _card("MON GARAGE", "Véhicules : %d • Objets rares : %d\nLes véhicules de collection conservent leur marque, modèle et valeur." % [vehicle_collection.size(), collection_items.size()])
    _label("LOGOS ET CONSTRUCTEURS")
    _button("🔵 BMW • Série 3 classique • 12 000 €", _buy_branded_vehicle.bind("BMW", "Série 3 classique", 12000), age >= 18 and money >= 12000)
    _button("⚫ AUDI • Quattro ancienne • 18 000 €", _buy_branded_vehicle.bind("Audi", "Quattro ancienne", 18000), age >= 18 and money >= 18000)
    _button("⭐ Mercedes-Benz • 190E • 16 000 €", _buy_branded_vehicle.bind("Mercedes-Benz", "190E", 16000), age >= 18 and money >= 16000)
    _button("🦁 Peugeot • 205 GTI • 14 000 €", _buy_branded_vehicle.bind("Peugeot", "205 GTI", 14000), age >= 18 and money >= 14000)
    _button("💎 Renault • Clio Williams • 22 000 €", _buy_branded_vehicle.bind("Renault", "Clio Williams", 22000), age >= 18 and money >= 22000)
    _button("🐎 Ferrari • F355 • 95 000 €", _buy_branded_vehicle.bind("Ferrari", "F355", 95000), age >= 18 and money >= 95000)
    _button("🏎️ Porsche • 911 classique • 75 000 €", _buy_branded_vehicle.bind("Porsche", "911 classique", 75000), age >= 18 and money >= 75000)
    _button("Acheter un objet rare • 1 500 €", _collect_object, age >= 18 and money >= 1500)
    for vehicle in vehicle_collection:
        _label("🚘 " + str(vehicle))
    for item in collection_items:
        _label("🏆 " + str(item.get("name", "Objet rare")) + " • " + str(item.get("rarity", "Non classé")) + " • valeur estimée " + str(item.get("value", 0)) + " €")
    _title("Immeubles et grands investissements")
    _card("AGENCE IMMOBILIÈRE", ("Agence ouverte • Niveau " + str(agency_level) + (" • Gestionnaire salarié" if property_manager else " • Gestion personnelle")) if real_estate_agency else "Pas encore d'agence. Une agence permet de développer ton portefeuille et de gérer davantage de biens.")
    if not real_estate_agency:
        _button("Créer mon agence immobilière • 25 000 €", _open_real_estate_agency, age >= 18 and money >= 25000)
    else:
        _button("Améliorer mon agence • 15 000 €", _upgrade_real_estate_agency, money >= 15000)
        if not property_manager:
            _button("Embaucher un gestionnaire • 3 000 €", _hire_property_manager, money >= 3000)
        else:
            _button("Licencier le gestionnaire", _fire_property_manager)
    var buildings := [
        {"name":"Petit immeuble de rapport","units":4,"price":420000,"rent":650,"cost":8000},
        {"name":"Immeuble de centre-ville","units":8,"price":950000,"rent":720,"cost":16000},
        {"name":"Résidence familiale","units":16,"price":2100000,"rent":790,"cost":32000},
        {"name":"Grande résidence","units":32,"price":4800000,"rent":850,"cost":65000},
        {"name":"Résidence premium","units":50,"price":9500000,"rent":1250,"cost":120000},
        {"name":"Complexe immobilier","units":100,"price":22000000,"rent":1100,"cost":260000}
    ]
    for building in buildings:
        var building_label := str(building.name) + " • " + str(building.units) + " logements • " + _money_text(int(building.price)) + " € • loyers " + _money_text(int(building.rent)) + " €/mois/unité"
        _button(building_label + "\nAcheter l'immeuble", _buy_building.bind(building), real_estate_agency and money >= int(building.price) and age >= 18)
    if not legal_cases.is_empty():
        _title("Dossiers locatifs")
        for case_index in range(legal_cases.size()):
            var case: Dictionary = legal_cases[case_index]
            _property_card_label(page, str(case.get("tenant_name", "Locataire")) + " • " + str(case.get("property", "Bien")) + " • " + str(case.get("stage", "Impayé")))
            _button("Passer à l'étape suivante du dossier", _advance_legal_case.bind(case_index))
    _title("PARC ANIMALIER ET ZOO")
    _card("MON PARC", ("Zoo ouvert • niveau %d • %d animaux" % [zoo_level, zoo_animals.size()]) if zoo_open else "Crée ton propre parc animalier, recrute des soigneurs et accueille des visiteurs.")
    if not zoo_open:
        _button("Ouvrir un petit parc animalier • 150 000 €", _open_zoo, age >= 18 and money >= 150000)
    else:
        _button("Agrandir le zoo • 75 000 €", _upgrade_zoo, money >= 75000)
        _button("Accueillir un animal au zoo • 8 000 €", _add_zoo_animal, money >= 8000 and zoo_animals.size() < 30)
        _button("Organiser une journée au zoo", _zoo_open_day)
        _label("Animaux du parc : " + ", ".join(zoo_animals))
    _title("COLLECTION DE VÉHICULES ET MUSÉE")
    _card("MON MUSÉE", "Véhicules exposés : %d\nMusée : %s\nEntrée : %d €\nVisiteurs cumulés : %d" % [vehicle_collection.size(), "Ouvert" if vehicle_museum_open else "Fermé", museum_ticket_price, museum_visitors])
    _button("Acheter une voiture de collection • 8 000 €", _buy_collectible_vehicle.bind("Voiture ancienne", 8000), age >= 18 and money >= 8000)
    _button("Acheter une sportive à exposer • 35 000 €", _buy_collectible_vehicle.bind("Voiture sportive", 35000), age >= 18 and money >= 35000)
    _button("Acheter une moto de collection • 5 000 €", _buy_collectible_vehicle.bind("Moto ancienne", 5000), age >= 18 and money >= 5000)
    _button("Ouvrir mon musée automobile • 25 000 €", _open_vehicle_museum, age >= 18 and money >= 25000 and not vehicle_museum_open and vehicle_collection.size() > 0)
    _button("Régler l'entrée du musée à 8 €", _set_museum_price.bind(8), vehicle_museum_open)
    _button("Régler l'entrée du musée à 12 €", _set_museum_price.bind(12), vehicle_museum_open)
    _button("Régler l'entrée du musée à 20 €", _set_museum_price.bind(20), vehicle_museum_open)
    _button("Accueillir les visiteurs du musée", _museum_open_day, vehicle_museum_open)
    _label("Collection : " + (", ".join(vehicle_collection) if not vehicle_collection.is_empty() else "Aucun véhicule"))
    _title("BROCANTE, EXPERTISES ET ENCHÈRES")
    _card("MON COMMERCE D'OBJETS", ("Brocante ouverte • expertise niveau %d" % appraisal_skill) if antique_shop_open else "Achète des objets sur les marchés, fais-les expertiser puis revends-les ou expose-les.")
    if not antique_shop_open:
        _button("Ouvrir ma brocante • 3 500 €", _open_antique_shop, age >= 18 and money >= 3500)
    else:
        _button("Visiter un marché aux puces • 80 €", _visit_flea_market, money >= 80)
        _button("Expertiser un objet • 35 €", _appraise_item, money >= 35 and not flea_market_inventory.is_empty())
        _button("Revendre un objet expertisé", _sell_antique, not flea_market_inventory.is_empty())
        _button("Exposer mes objets dans la brocante", _display_antique, not flea_market_inventory.is_empty())
        _button("Organiser une vente aux enchères", _run_auction, not flea_market_inventory.is_empty())
        for lot in flea_market_inventory:
            _label(str(lot.get("name", "Objet")) + " • achat " + str(lot.get("buy", 0)) + " € • estimation " + str(lot.get("value", 0)) + " € • " + str(lot.get("authenticity", "Non expertisé")))
    var properties := [
        {"name":"Studio cosy","category":"Appartements","price":85000,"rent":550,"rooms":"1 pièce • 28 m²","image":"res://assets/apartment.svg","description":"Un premier logement pratique en centre-ville."},
        {"name":"Appartement T3","category":"Appartements","price":165000,"rent":850,"rooms":"3 pièces • 68 m²","image":"res://assets/apartment.svg","description":"Un appartement lumineux avec balcon."},
        {"name":"Maison familiale","category":"Maisons","price":295000,"rent":1350,"rooms":"5 pièces • 120 m²","image":"res://assets/house.svg","description":"Une maison avec jardin pour toute la famille."},
        {"name":"Maison de campagne","category":"Maisons","price":385000,"rent":1650,"rooms":"6 pièces • 155 m²","image":"res://assets/house.svg","description":"Une grande maison au calme avec terrain."},
        {"name":"Villa avec piscine","category":"Villas","price":620000,"rent":2900,"rooms":"6 pièces • 180 m²","image":"res://assets/villa.svg","description":"Une villa moderne avec piscine et jardin."},
        {"name":"Villa de prestige","category":"Villas","price":1250000,"rent":5800,"rooms":"8 pièces • 310 m²","image":"res://assets/villa.svg","description":"Une propriété haut de gamme avec grandes terrasses."},
        {"name":"Château du Val","category":"Châteaux","price":4500000,"rent":18000,"rooms":"15 pièces • 1 200 m²","image":"res://assets/castle.svg","description":"Un château historique avec parc arboré."},
        {"name":"Domaine royal","category":"Châteaux","price":8900000,"rent":32000,"rooms":"24 pièces • 2 400 m²","image":"res://assets/castle.svg","description":"Un vaste domaine avec dépendances et jardins."}
    ]
    for property in properties:
        if property_filter != "Tous" and property.category != property_filter:
            continue
        var panel := PanelContainer.new()
        var style := StyleBoxFlat.new()
        style.bg_color = Color("#1B2636")
        style.set_corner_radius_all(14)
        style.content_margin_left = 10
        style.content_margin_right = 10
        style.content_margin_top = 10
        style.content_margin_bottom = 10
        panel.add_theme_stylebox_override("panel", style)
        page.add_child(panel)
        var card_box := VBoxContainer.new()
        card_box.add_theme_constant_override("separation", 7)
        panel.add_child(card_box)
        var picture := TextureRect.new()
        picture.custom_minimum_size = Vector2(0, 145)
        picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
        picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
        var texture = load(str(property.image))
        if texture:
            picture.texture = texture
        card_box.add_child(picture)
        var heading := Label.new()
        heading.text = str(property.name)
        heading.add_theme_font_size_override("font_size", 18)
        heading.add_theme_color_override("font_color", Color("#2563EB"))
        card_box.add_child(heading)
        _property_card_label(card_box, str(property.rooms))
        _property_card_label(card_box, str(property.description))
        var price_label := Label.new()
        price_label.text = "Achat : " + _money_text(int(property.price)) + " € • Location : " + _money_text(int(property.rent)) + " €/mois"
        price_label.add_theme_color_override("font_color", Color("#8cf28a"))
        card_box.add_child(price_label)
        var actions := HBoxContainer.new()
        card_box.add_child(actions)
        var buy := Button.new()
        buy.text = "Acheter"
        buy.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        buy.custom_minimum_size.y = 44
        buy.disabled = age < 18 or money < int(property.price)
        buy.pressed.connect(_property_action.bind(property, "buy"))
        actions.add_child(buy)
        var invest := Button.new()
        invest.text = "Acheter pour louer"
        invest.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        invest.custom_minimum_size.y = 44
        invest.disabled = age < 18 or money < int(property.price)
        invest.pressed.connect(_property_action.bind(property, "invest"))
        actions.add_child(invest)
        var rent := Button.new()
        rent.text = "Louer"
        rent.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        rent.custom_minimum_size.y = 44
        rent.disabled = age < 18 or money < int(property.rent)
        rent.pressed.connect(_property_action.bind(property, "rent"))
        actions.add_child(rent)



func _adopt_pet(kind: String, cost: int) -> void:
    if money < cost or age < 6: return
    money -= cost
    var names := ["Milo", "Nala", "Oscar", "Luna", "Ruby", "Toby", "Bella", "Simba"]
    var pet_name: String = names[randi_range(0, names.size() - 1)]
    pets.append({"name": pet_name, "kind": kind, "health": 100, "happiness": 75})
    monthly_cost += 12 if kind == "Lapin" else (25 if kind == "Chat" else (45 if kind == "Chien" else 110))
    _log("Tu as adopté " + pet_name + ", un(e) " + kind + ". Les frais d'entretien mensuels augmentent.")
    _save_game()
    _build_ui()

func _care_pet(index: int) -> void:
    if index < 0 or index >= pets.size() or money < 15: return
    money -= 15
    var pet: Dictionary = pets[index]
    pet["health"] = min(100, int(pet.get("health", 100)) + 8)
    pet["happiness"] = min(100, int(pet.get("happiness", 70)) + 18)
    pets[index] = pet
    _log("Tu as pris soin de " + str(pet.get("name", "ton animal")) + ".")
    _save_game()
    _build_ui()

func _open_zoo() -> void:
    if money < 150000 or age < 18 or zoo_open: return
    money -= 150000
    zoo_open = true
    zoo_level = 1
    _log("Tu as ouvert ton parc animalier. Il faudra financer les soins, les installations et les équipes.")
    _save_game()
    _build_ui()

func _upgrade_zoo() -> void:
    if not zoo_open or money < 75000: return
    money -= 75000
    zoo_level += 1
    _log("Ton parc animalier s'agrandit et peut accueillir davantage de visiteurs.")
    _save_game()
    _build_ui()

func _add_zoo_animal() -> void:
    if not zoo_open or money < 8000 or zoo_animals.size() >= 30: return
    money -= 8000
    var species := ["Girafe", "Zèbre", "Lémurien", "Flamant rose", "Loutre", "Suricate", "Capybara", "Tortue géante"]
    var animal: String = species[randi_range(0, species.size() - 1)]
    zoo_animals.append(animal)
    _log("Le zoo accueille un(e) " + animal + ". Les frais de soins et d'alimentation augmentent.")
    _save_game()
    _build_ui()

func _zoo_open_day() -> void:
    if not zoo_open: return
    var visitors := randi_range(80, 180) * zoo_level
    var revenue := visitors * 16
    var costs := visitors * 5 + zoo_animals.size() * 180
    money += revenue - costs
    zoo_visitors += visitors
    happiness = min(100, happiness + 3)
    _log("Journée au zoo : %d visiteurs, recettes %d €, dépenses %d €, résultat %d €." % [visitors, revenue, costs, revenue - costs])
    _save_game()
    _build_ui()

func _buy_branded_vehicle(brand: String, model: String, cost: int) -> void:
    if money < cost or age < 18: return
    money -= cost
    var vehicle_label := brand + " • " + model
    vehicle_collection.append(vehicle_label)
    _log("Nouvelle acquisition dans ton garage : " + vehicle_label + " pour " + _money_text(cost) + " €.")
    _save_game()
    _build_ui()


func _buy_collectible_vehicle(kind: String, cost: int) -> void:
    if money < cost or age < 18: return
    money -= cost
    vehicle_collection.append(kind)
    _log("Tu as acheté pour ta collection : " + kind + ".")
    _save_game()
    _build_ui()

func _open_vehicle_museum() -> void:
    if money < 25000 or vehicle_collection.is_empty() or vehicle_museum_open: return
    money -= 25000
    vehicle_museum_open = true
    _log("Ton musée automobile ouvre ses portes. Tu peux fixer un tarif d'entrée.")
    _save_game()
    _build_ui()

func _set_museum_price(price: int) -> void:
    museum_ticket_price = price
    _log("Le billet du musée coûte désormais " + str(price) + " €.")
    _save_game()
    _build_ui()

func _museum_open_day() -> void:
    if not vehicle_museum_open: return
    var visitors := randi_range(15, 65) + vehicle_collection.size() * 12
    var revenue := visitors * museum_ticket_price
    var costs := visitors * 2 + vehicle_collection.size() * 35
    money += revenue - costs
    museum_visitors += visitors
    _log("Musée automobile : %d visiteurs, recettes %d €, frais %d €, bénéfice %d €." % [visitors, revenue, costs, revenue - costs])
    _save_game()
    _build_ui()

func _open_antique_shop() -> void:
    if money < 3500 or age < 18 or antique_shop_open: return
    money -= 3500
    antique_shop_open = true
    _log("Tu as ouvert ta brocante.")
    _save_game()
    _build_ui()

func _visit_flea_market() -> void:
    if money < 80 or not antique_shop_open: return
    money -= 80
    var objects := [
        {"name":"Vase ancien","buy":35,"value":95,"authenticity":"À expertiser"},
        {"name":"Montre vintage","buy":120,"value":260,"authenticity":"À expertiser"},
        {"name":"Figurine de collection","buy":55,"value":180,"authenticity":"À expertiser"},
        {"name":"Lampe rétro","buy":40,"value":110,"authenticity":"À expertiser"},
        {"name":"Tableau ancien","buy":180,"value":520,"authenticity":"À expertiser"},
        {"name":"Bibelot signé","buy":90,"value":350,"authenticity":"À expertiser"},
        {"name":"Objet fantaisie","buy":25,"value":100,"authenticity":"À expertiser"}
    ]
    var item: Dictionary = objects[randi_range(0, objects.size() - 1)].duplicate(true)
    if money < int(item.buy):
        _log("Tu as repéré des objets au marché, mais tu n'as pas assez d'argent pour cet achat.")
    else:
        money -= int(item.buy)
        flea_market_inventory.append(item)
        _log("Tu as acheté " + str(item.name) + " à bas prix sur un marché aux puces.")
    _save_game()
    _build_ui()

func _appraise_item() -> void:
    if flea_market_inventory.is_empty() or money < 35: return
    money -= 35
    var index := -1
    for i in range(flea_market_inventory.size()):
        if str(flea_market_inventory[i].get("authenticity", "")) == "À expertiser":
            index = i
            break
    if index == -1:
        _log("Tous tes objets ont déjà été expertisés.")
    else:
        var item: Dictionary = flea_market_inventory[index]
        var genuine_chance := 55 + appraisal_skill * 5
        var genuine := randi_range(1, 100) <= genuine_chance
        if genuine:
            item["authenticity"] = "Authentique"
            item["value"] = int(item.value * 1.25)
        else:
            item["authenticity"] = "Contrefaçon détectée"
            item["value"] = int(item.buy * 0.35)
        flea_market_inventory[index] = item
        appraisal_skill += 1
        _log("Expertise de " + str(item.name) + " : " + str(item.authenticity) + ". Valeur estimée : " + str(item.value) + " €.")
    _save_game()
    _build_ui()

func _sell_antique() -> void:
    if flea_market_inventory.is_empty(): return
    var item: Dictionary = flea_market_inventory.pop_front()
    var value := int(item.get("value", item.get("buy", 0)))
    if str(item.get("authenticity", "")) == "À expertiser": value = int(value * 0.6)
    money += value
    _log("Tu as vendu " + str(item.get("name", "un objet")) + " pour " + str(value) + " €.")
    _save_game()
    _build_ui()

func _display_antique() -> void:
    if flea_market_inventory.is_empty(): return
    var item: Dictionary = flea_market_inventory.pop_front()
    _log("Tu exposes " + str(item.get("name", "un objet")) + " dans ta brocante. Il attire des curieux, mais reste dans ta collection.")
    flea_market_inventory.append(item)
    happiness = min(100, happiness + 2)
    _save_game()
    _build_ui()

func _run_auction() -> void:
    if flea_market_inventory.is_empty(): return
    var item: Dictionary = flea_market_inventory.pop_front()
    var value := int(item.get("value", item.get("buy", 0)))
    var sale := int(value * randf_range(0.75, 1.65))
    money += sale
    auction_lots.append({"name": str(item.get("name", "Objet")), "sale": sale, "year": year})
    _log("Vente aux enchères : " + str(item.get("name", "Objet")) + " adjugé pour " + str(sale) + " €.")
    _save_game()
    _build_ui()

func _open_real_estate_agency() -> void:
    if age < 18 or money < 25000 or real_estate_agency:
        return
    money -= 25000
    real_estate_agency = true
    agency_level = 1
    _log("Tu as ouvert ton agence immobilière. Tu peux maintenant investir dans des immeubles entiers.")
    _save_game()
    _build_ui()

func _upgrade_real_estate_agency() -> void:
    if not real_estate_agency or money < 15000:
        return
    money -= 15000
    agency_level += 1
    _log("Ton agence immobilière passe au niveau " + str(agency_level) + ".")
    _save_game()
    _build_ui()

func _hire_property_manager() -> void:
    if not real_estate_agency or property_manager or money < 3000:
        return
    money -= 3000
    property_manager = true
    _log("Tu as recruté un gestionnaire immobilier. Il s'occupera du suivi courant contre un salaire annuel.")
    _save_game()
    _build_ui()

func _fire_property_manager() -> void:
    property_manager = false
    _log("Tu as mis fin au contrat de ton gestionnaire immobilier.")
    _save_game()
    _build_ui()

func _buy_building(building: Dictionary) -> void:
    var price := int(building.price)
    if not real_estate_agency or money < price:
        return
    money -= price
    var units := int(building.units)
    for unit_index in range(units):
        rental_properties.append({"name": str(building.name) + " • logement " + str(unit_index + 1), "rent": int(building.rent), "tenant": false, "tenant_name": "", "status": "Disponible", "condition": 100, "arrears": 0, "kindness": 50, "missed_payments": 0, "building": str(building.name)})
    owned_properties.append(str(building.name))
    _log("Tu as acheté " + str(building.name) + " comprenant " + str(units) + " logements. Il faut maintenant les louer et les entretenir.")
    _save_game()
    _build_ui()

func _advance_legal_case(index: int) -> void:
    if index < 0 or index >= legal_cases.size():
        return
    var case: Dictionary = legal_cases[index]
    var stage := str(case.get("stage", "Impayés"))
    if stage == "Impayés":
        case["stage"] = "Relance amiable envoyée"
        _log("Tu as envoyé une relance amiable à " + str(case.get("tenant_name", "ton locataire")) + ".")
    elif stage == "Relance amiable envoyée":
        case["stage"] = "Mise en demeure"
        _log("Tu as enregistré une mise en demeure dans le jeu. Le dossier locatif progresse.")
    elif stage == "Mise en demeure":
        case["stage"] = "Procédure judiciaire simulée"
        _log("Le dossier passe à une procédure judiciaire simulée. La résolution peut prendre du temps et coûter des frais.")
    elif stage == "Procédure judiciaire simulée":
        case["stage"] = "Départ du locataire"
        _log("Le locataire quitte le logement après la procédure simulée. Le logement redevient disponible.")
        for rental_index in range(rental_properties.size()):
            var rental: Dictionary = rental_properties[rental_index]
            if str(rental.get("tenant_name", "")) == str(case.get("tenant_name", "")) and str(rental.get("name", "")) == str(case.get("property", "")):
                rental["tenant"] = false
                rental["tenant_name"] = ""
                rental["status"] = "Disponible après départ"
                rental_properties[rental_index] = rental
        legal_cases.remove_at(index)
        _save_game()
        _build_ui()
        return
    legal_cases[index] = case
    _save_game()
    _build_ui()

func _tenant_action(index: int, action: String) -> void:
    if index < 0 or index >= rental_properties.size():
        return
    var tenant: Dictionary = rental_properties[index]
    if action == "tenant":
        var names := ["Camille Martin", "Lucas Bernard", "Inès Robert", "Hugo Petit", "Sarah Moreau", "Noah Garcia", "Emma Laurent", "Léo Simon"]
        tenant["tenant"] = true
        tenant["tenant_name"] = names[randi_range(0, names.size() - 1)]
        tenant["status"] = "Nouveau locataire"
        tenant["kindness"] = randi_range(25, 90)
        tenant["missed_payments"] = 0
        _log(str(tenant["tenant_name"]) + " vient de louer ton bien. Tu découvriras son comportement au fil du temps.")
    elif action == "collect":
        var rent_due := int(tenant.get("rent", 0))
        if randi_range(1, 100) <= int(tenant.get("kindness", 50)):
            var due := rent_due + int(tenant.get("arrears", 0))
            money += due
            tenant["arrears"] = 0
            tenant["missed_payments"] = 0
            tenant["status"] = "Loyer payé"
            _log(str(tenant["tenant_name"]) + " a payé " + _money_text(due) + " €. Le compte est à jour.")
        else:
            tenant["arrears"] = int(tenant.get("arrears", 0)) + rent_due
            tenant["missed_payments"] = int(tenant.get("missed_payments", 0)) + 1
            tenant["status"] = "Loyer impayé"
            if int(tenant.get("missed_payments", 0)) >= 3:
                var already_open := false
                for existing_case in legal_cases:
                    if str(existing_case.get("property", "")) == str(tenant.get("name", "")):
                        already_open = true
                if not already_open:
                    legal_cases.append({"tenant_name": str(tenant.get("tenant_name", "")), "property": str(tenant.get("name", "")), "stage": "Impayés"})
            _log(str(tenant["tenant_name"]) + " n'a pas payé. Impayés cumulés : " + _money_text(int(tenant["arrears"])) + " €.")
    elif action == "talk":
        if randi_range(1, 100) <= 70:
            tenant["kindness"] = min(100, int(tenant.get("kindness", 50)) + 8)
            tenant["status"] = "Bonne entente"
            _log(str(tenant["tenant_name"]) + " s'est montré sympathique. Votre relation s'améliore.")
        else:
            tenant["kindness"] = max(0, int(tenant.get("kindness", 50)) - 5)
            tenant["status"] = "Relation tendue"
            _log(str(tenant["tenant_name"]) + " s'est montré désagréable.")
    elif action == "repair" and money >= 300:
        money -= 300
        tenant["condition"] = min(100, int(tenant.get("condition", 100)) + 25)
        tenant["status"] = "Logement entretenu"
        _log("Tu as dépensé 300 € pour réparer le logement.")
    rental_properties[index] = tenant
    _save_game()
    _build_ui()

func _property_card_label(parent: VBoxContainer, value: String) -> void:
    var label := Label.new()
    label.text = value
    label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    label.add_theme_color_override("font_color", Color("#303846"))
    parent.add_child(label)

func _property_action(property: Dictionary, action: String) -> void:
    var property_name := str(property.name)
    if action == "invest":
        var investment_price := int(property.price)
        if age >= 18 and money >= investment_price:
            money -= investment_price
            owned_properties.append(property_name)
            rental_properties.append({"name": property_name, "rent": int(property.rent), "tenant": false, "tenant_name": "", "status": "Disponible", "condition": 100, "arrears": 0, "kindness": 50, "missed_payments": 0})
            _log("Tu as acheté " + property_name + " comme investissement locatif. Trouve maintenant un locataire.")
        else:
            _log("Fonds insuffisants pour cet investissement.")
    elif action == "buy":
        var price := int(property.price)
        if money >= price:
            money -= price
            owned_properties.append(property_name)
            housing = property_name
            monthly_cost = 0
            _log("Tu as acheté " + property_name + " pour " + str(price) + " €.")
        else:
            _log("Tu n'as pas assez d'argent pour acheter " + property_name + ".")
    else:
        var rent_price := int(property.rent)
        if money >= rent_price:
            money -= rent_price
            housing = property_name + " (location)"
            monthly_cost = rent_price
            _log("Tu as loué " + property_name + " pour " + str(rent_price) + " € par mois.")
        else:
            _log("Tu n'as pas assez d'argent pour payer le premier mois de location.")
    _save_game()
    _build_ui()

func _journal_page() -> void:
    _title("Journal de ta vie")
    _title("ACTUALITÉS MONDIALES")
    _card("ÉTAT DU MONDE EN " + str(year), latest_world_news + "\nÉconomie : %d/100 • Inflation : %.1f%% • Technologie : niveau %d • Climat : %d/100" % [world_economy, world_inflation, world_tech, world_climate])
    for news in world_news_history:
        _card(str(news.get("year", year)) + " • " + str(news.get("category", "Monde")), str(news.get("headline", "")) + "\n" + str(news.get("detail", "")))
    _title("JOURNAL PERSONNEL")
    if journal.is_empty():
        _label("Ton histoire commence ici. Chaque décision importante sera conservée.")
    for entry in journal:
        _card("Année " + str(entry.get("year", year)), str(entry.get("text", "")))


func _ensure_world() -> void:
    if world_cities.is_empty():
        world_cities = [{"name":"Laragne-Montéglin","population":4200,"development":48,"housing":96},{"name":"Gap","population":41000,"development":64,"housing":112},{"name":"Sisteron","population":7600,"development":55,"housing":103},{"name":"Marseille","population":870000,"development":78,"housing":138},{"name":"Lyon","population":520000,"development":80,"housing":145},{"name":"Paris","population":2100000,"development":92,"housing":190}]
    if world_population.is_empty():
        var names := ["Lucas","Emma","Hugo","Lina","Nathan","Chloé","Enzo","Manon","Jules","Sarah","Noah","Camille","Léo","Inès","Tom","Jade"]
        var jobs := ["Vendeur","Infirmier","Artisan","Chauffeur","Enseignant","Cuisinier","Développeur","Sans emploi","Étudiant","Commerçant"]
        for i in range(32):
            var city: Dictionary = world_cities[randi_range(0,world_cities.size()-1)]
            world_population.append({"name":names[i%names.size()] + str(i+1),"age":randi_range(18,70),"job":jobs[randi_range(0,jobs.size()-1)],"city":str(city.name),"happiness":randi_range(35,90)})
    if family_tree.is_empty():
        family_tree = [{"name":"Parent 1","role":"Parent","age":30,"alive":true},{"name":"Parent 2","role":"Parent","age":29,"alive":true}]

func _simulate_living_world() -> void:
    _ensure_world()
    for i in range(world_population.size()):
        var npc: Dictionary = world_population[i]
        npc["age"] = int(npc.get("age",18))+1
        npc["happiness"] = clampi(int(npc.get("happiness",60))+randi_range(-7,7),0,100)
        if str(npc.get("job","")) == "Sans emploi" and randi_range(1,100)<=25:
            npc["job"]="Employé"
        elif str(npc.get("job","")) != "Sans emploi" and randi_range(1,100)<=4:
            npc["job"]="Sans emploi"
        if randi_range(1,100)<=6:
            var destination: Dictionary = world_cities[randi_range(0,world_cities.size()-1)]
            npc["city"]=str(destination.name)
            _log(str(npc.name)+" a déménagé à "+str(destination.name)+".")
        world_population[i]=npc
    for i in range(world_cities.size()):
        var city: Dictionary=world_cities[i]
        city["population"]=max(500,int(city.get("population",1000))+randi_range(-60,100))
        city["development"]=clampi(int(city.get("development",50))+randi_range(-2,3),10,100)
        city["housing"]=clampi(int(city.get("housing",100))+int(round(world_inflation*0.4))+randi_range(-2,2),60,250)
        world_cities[i]=city
    var local := _city_data(current_city)
    if not local.is_empty():
        city_development=int(local.get("development",50))
        city_housing_index=int(local.get("housing",100))

func _city_data(city_name: String) -> Dictionary:
    for city in world_cities:
        if str(city.get("name",""))==city_name:
            return city
    return {}

func _age_family_generation() -> void:
    for i in range(family_tree.size()):
        var member: Dictionary=family_tree[i]
        if bool(member.get("alive",true)):
            member["age"]=int(member.get("age",0))+1
            if int(member.age)>=85 and randi_range(1,100)<=10:
                member["alive"]=false
                _log(str(member.name)+" est décédé à un âge avancé.")
        family_tree[i]=member
    for child_index in range(children):
        var exists := false
        for member in family_tree:
            if str(member.get("role",""))=="Enfant" and int(member.get("index",-1))==child_index:
                exists=true
        if not exists:
            family_tree.append({"name":"Enfant "+str(child_index+1),"role":"Enfant","age":0,"index":child_index,"alive":true})

func _resolve_world_event_if_needed() -> void:
    if not active_world_event.is_empty() or randi_range(1,100)>40:
        return
    var events := [
        {"title":"Une entreprise locale recrute","description":"Une nouvelle société ouvre dans ta région.","a":"Postuler","b":"Passer","kind":"job"},
        {"title":"Un festival arrive en ville","description":"Les commerces attendent des visiteurs.","a":"Participer • 60 €","b":"Tenir un stand • 300 €","kind":"festival"},
        {"title":"Un proche a besoin de soutien","description":"Un membre de ta famille traverse une période difficile.","a":"Aider • 100 €","b":"Prendre des nouvelles","kind":"family"},
        {"title":"Une opportunité d'investissement","description":"Un commerce cherche un associé pour se développer.","a":"Investir • 1 000 €","b":"Décliner","kind":"investment"},
        {"title":"Une proposition médiatique","description":"Une émission populaire souhaite t'inviter grâce à ta notoriété.","a":"Accepter","b":"Refuser","kind":"media"},
        {"title":"Une campagne municipale","description":"Un candidat local te propose de rejoindre son équipe.","a":"Rejoindre","b":"Rester neutre","kind":"politics"},
        {"title":"Un contrôle judiciaire","description":"Une ancienne affaire revient dans l'actualité. Tu dois régulariser ta situation.","a":"Payer les frais • 400 €","b":"Ignorer","kind":"legal"},
        {"title":"Un héritage inattendu","description":"Un membre éloigné de ta famille te lègue une petite somme.","a":"Accepter l'héritage","b":"Refuser","kind":"inheritance"},
        {"title":"Un concours international","description":"Une compétition peut faire décoller ta carrière et ta réputation.","a":"Participer • 250 €","b":"Passer","kind":"contest"},
        {"title":"Une panne importante","description":"Un équipement ou un bien nécessite des réparations urgentes.","a":"Réparer • 600 €","b":"Reporter","kind":"repair"},
        {"title":"Une rencontre marquante","description":"Une personne importante entre dans ta vie.","a":"Faire connaissance","b":"Garder ses distances","kind":"meeting"}
    ]
    active_world_event=events[randi_range(0,events.size()-1)]
    _log("Événement mondial : "+str(active_world_event.title)+". Une décision t'attend dans l'onglet Monde.")

func _choose_world_event(choice: int) -> void:
    if active_world_event.is_empty() or choice < 0 or choice > 1: return
    var kind:=str(active_world_event.get("kind",""))
    if kind=="job" and choice==0 and job=="Aucun":
        job="Employé polyvalent"
        salary=1750
        _log("Tu as obtenu un emploi grâce à l'ouverture d'une entreprise locale.")
    elif kind=="festival" and choice==0 and money>=60:
        money-=60
        happiness=min(100,happiness+12)
        _log("Tu as participé au festival.")
    elif kind=="festival" and choice==1 and money>=300:
        money-=300
        money+=520
        _log("Ton stand au festival a rapporté 520 €.")
    elif kind=="family":
        if choice==0 and money>=100:
            money-=100
            relationship=min(100,relationship+10)
        else:
            relationship=min(100,relationship+4)
        _log("Tu as soutenu un proche et renforcé les liens familiaux.")
    elif kind=="investment" and choice==0 and money>=1000:
        money-=1000
        business_monthly_profit += 250
        _log("Ton investissement soutient un commerce local et rapporte un potentiel de 250 € par mois.")
    elif kind=="media" and choice==0:
        _gain_fame(randi_range(8,22),"Médias","Tu as participé à une émission populaire")
    elif kind=="politics" and choice==0:
        political_role = "Militant local"
        political_support = min(100,political_support+12)
        _log("Tu rejoins une équipe de campagne locale.")
    elif kind=="legal" and choice==0 and money>=400:
        money-=400
        _log("Tu as réglé les frais liés à ton dossier judiciaire.")
    elif kind=="legal" and choice==1:
        criminal_record.append({"year":year,"offence":"Non-respect d'une convocation","sentence":0})
        _log("Tu ignores la convocation. Ton dossier judiciaire est aggravé.")
    elif kind=="inheritance" and choice==0:
        var legacy := randi_range(500,5000)
        money+=legacy
        _log("Tu acceptes un héritage de "+_money_text(legacy)+" €.")
    elif kind=="contest" and choice==0 and money>=250:
        money-=250
        if randi_range(1,100)<=45:
            _gain_fame(18,"Compétition","Tu as remporté une compétition")
            money+=1200
        else:
            _log("Tu as participé à la compétition sans atteindre le podium.")
    elif kind=="repair" and choice==0 and money>=600:
        money-=600
        health=min(100,health+2)
        _log("Les réparations urgentes sont terminées.")
    elif kind=="meeting" and choice==0:
        friends+=1
        relationship=min(100,relationship+5)
        _log("Une nouvelle rencontre devient une relation amicale.")
    else:
        _log("Tu as laissé passer cette occasion.")
    active_world_event={}
    event_choice_selected = -1
    _save_game()
    _build_ui()

func _world_page() -> void:
    _title("Monde vivant")
    _ensure_world()
    _card("TA VILLE",current_city+" • développement "+str(city_development)+"/100 • indice immobilier "+str(city_housing_index))
    _title("VILLES")
    for city in world_cities:
        var name:=str(city.get("name",""))
        _button(name+" • "+String.num_int64(int(city.get("population",0)))+" habitants • immobilier "+str(city.get("housing",100)),_move_city.bind(name),name!=current_city and money>=350)
    _title("ÉVÉNEMENT À DÉCIDER")
    if active_world_event.is_empty():
        _label("Aucun événement en attente. Avance une année pour faire évoluer le monde.")
    else:
        _card(str(active_world_event.title),str(active_world_event.description))
        _button(str(active_world_event.a),_choose_world_event.bind(0))
        _button(str(active_world_event.b),_choose_world_event.bind(1))
    _title("VOYAGES INTERNATIONAUX")
    _card("PASSEPORT", "Pays visités : %d • Expérience voyage : %d" % [visited_countries.size(), travel_skill])
    var destinations := [
        {"country":"Espagne","city":"Barcelone","cost":650},
        {"country":"Italie","city":"Rome","cost":850},
        {"country":"Royaume-Uni","city":"Londres","cost":1100},
        {"country":"Japon","city":"Tokyo","cost":2600},
        {"country":"États-Unis","city":"New York","cost":2400},
        {"country":"Canada","city":"Montréal","cost":2100},
        {"country":"Australie","city":"Sydney","cost":3200},
        {"country":"Maroc","city":"Marrakech","cost":900}
    ]
    for destination in destinations:
        var country_name := str(destination.country)
        _button("✈ " + str(destination.city) + ", " + country_name + " • " + str(destination.cost) + " €", _visit_country.bind(country_name, str(destination.city), int(destination.cost)), money >= int(destination.cost))
    _title("POLITIQUE ET POUVOIR")
    _card("CARRIÈRE POLITIQUE", "Fonction : %s\nPopularité : %d/100\nCampagnes : %d" % [political_role, political_support, political_campaigns])
    _button("Adhérer à un mouvement local • 100 €", _political_join, age >= 18 and political_role == "Aucun" and money >= 100)
    _button("Faire campagne • 500 €", _political_campaign, age >= 18 and political_role != "Aucun" and money >= 500)
    _button("Se présenter aux élections", _political_election, age >= 18 and political_role != "Aucun" and political_campaigns > 0)
    _title("JUSTICE ET CASIER")
    _card("SITUATION JUDICIAIRE", "Condamnations : %d\nAnnées de prison restantes : %d\nStatut : %s" % [criminal_record.size(), prison_years, "Incarcéré" if prison_years > 0 else "Libre"])
    _button("Commettre une infraction fictive à risque", _commit_offence, age >= 16 and prison_years == 0)
    _button("Demander une libération conditionnelle", _request_release, prison_years > 0)
    _title("ÉVÉNEMENTS DE VIE")
    _card("MON HISTORIQUE", "Événements mondiaux vécus : %d\nDernier événement : %s" % [world_event_count, last_world_event if last_world_event != "" else "Aucun"])
    _title("HABITANTS")
    _label(str(world_population.size())+" habitants autonomes suivis. Ils vieillissent, changent d'emploi et déménagent.")
    for npc in world_population:
        if str(npc.get("city",""))==current_city:
            _card(str(npc.name)+" • "+str(npc.age)+" ans",str(npc.job)+" • bonheur "+str(npc.happiness)+"/100")
    _title("FAMILLE ET GÉNÉRATIONS")
    _card("ARBRE FAMILIAL","Membres suivis : "+str(family_tree.size())+" • Enfants : "+str(children))
    for member in family_tree:
        _label(str(member.name)+" • "+str(member.role)+" • "+str(member.age)+" ans"+(" • décédé" if not bool(member.get("alive",true)) else ""))
    _button("Partir en week-end • 250 €",_travel.bind("Week-end en France",250),money>=250)
    _button("Voyager à l'étranger • 1 200 €",_travel.bind("Voyage à l'étranger",1200),money>=1200)
    _button("Bilan médical • 120 €",_medical_check,money>=120)

func _move_city(name: String) -> void:
    if money<350: return
    money-=350
    current_city=name
    var city:=_city_data(name)
    city_development=int(city.get("development",50))
    city_housing_index=int(city.get("housing",100))
    _log("Tu as déménagé à "+name+".")
    _save_game()
    _build_ui()

func _travel(destination: String,cost: int) -> void:
    if money<cost: return
    money-=cost
    happiness=min(100,happiness+18)
    energy=min(100,energy+8)
    travel_history.append({"year":year,"destination":destination})
    _log("Voyage : "+destination+".")
    _save_game()
    _build_ui()

func _medical_check() -> void:
    if money<120: return
    money-=120
    health=min(100,health+10)
    _log("Bilan médical effectué : santé +10.")
    _save_game()
    _build_ui()

func _generate_world_news() -> void:
    var events := [
        {"category":"Économie","headline":"Les marchés connaissent une forte reprise","detail":"Les investissements repartent et les entreprises recrutent davantage.","economy":7,"inflation":0.4,"tech":0,"climate":0},
        {"category":"Économie","headline":"Une crise financière secoue plusieurs pays","detail":"Les banques deviennent prudentes, les crédits sont plus difficiles et le chômage progresse.","economy":-12,"inflation":0.8,"tech":0,"climate":0},
        {"category":"Technologie","headline":"Une nouvelle génération d'intelligence artificielle transforme le travail","detail":"De nouveaux métiers apparaissent tandis que certains emplois se transforment.","economy":3,"inflation":0.0,"tech":1,"climate":0},
        {"category":"Technologie","headline":"Une révolution dans les transports électriques","detail":"Les véhicules propres deviennent plus accessibles et les entreprises du secteur se développent.","economy":4,"inflation":-0.1,"tech":1,"climate":-1},
        {"category":"Environnement","headline":"Une année marquée par des catastrophes climatiques","detail":"Les assurances et les réparations coûtent plus cher dans plusieurs régions.","economy":-5,"inflation":0.7,"tech":0,"climate":8},
        {"category":"Environnement","headline":"Un grand accord international pour le climat","detail":"Les investissements dans les énergies renouvelables augmentent.","economy":2,"inflation":0.1,"tech":1,"climate":-5},
        {"category":"Santé","headline":"Une avancée médicale majeure est annoncée","detail":"De nouveaux traitements améliorent la prise en charge de plusieurs maladies.","economy":2,"inflation":0.0,"tech":1,"climate":0},
        {"category":"Société","headline":"Les grandes villes accélèrent leur transformation","detail":"Les transports publics, les logements et les services urbains évoluent.","economy":2,"inflation":0.2,"tech":0,"climate":-1},
        {"category":"Emploi","headline":"La semaine de travail évolue dans plusieurs secteurs","detail":"Certaines entreprises testent de nouveaux horaires et le télétravail se développe.","economy":1,"inflation":0.2,"tech":0,"climate":0},
        {"category":"Agriculture","headline":"Une mauvaise récolte fait grimper le prix des aliments","detail":"Les ménages ressentent la hausse des prix et les agriculteurs sont fragilisés.","economy":-3,"inflation":1.1,"tech":0,"climate":3},
        {"category":"Culture","headline":"Une vague culturelle attire les visiteurs du monde entier","detail":"Le tourisme et les loisirs profitent de nouveaux festivals et événements.","economy":3,"inflation":0.1,"tech":0,"climate":0},
        {"category":"Énergie","headline":"De nouvelles sources d'énergie entrent en service","detail":"La production énergétique devient plus stable et les coûts reculent progressivement.","economy":5,"inflation":-0.6,"tech":1,"climate":-2}
    ]
    var event: Dictionary = events[randi_range(0, events.size() - 1)]
    world_economy = clampi(world_economy + int(event.economy), 60, 140)
    world_inflation = clampf(world_inflation + float(event.inflation), -1.0, 12.0)
    world_tech = clampi(world_tech + int(event.tech), 1, 30)
    world_climate = clampi(world_climate + int(event.climate), 0, 100)
    latest_world_news = str(event.headline) + ". " + str(event.detail)
    world_news_history.push_front({"year":year,"category":str(event.category),"headline":str(event.headline),"detail":str(event.detail)})
    if world_news_history.size() > 30:
        world_news_history.pop_back()
    _log("ACTUALITÉ MONDIALE — " + str(event.category) + " : " + str(event.headline) + ".")
    world_event_count += 1
    last_world_event = str(event.headline)
    if business != "" and world_economy < 85:
        _log("Le ralentissement économique pèse sur les commandes de ton entreprise.")
    elif business != "" and world_economy > 115:
        _log("La croissance mondiale favorise les ventes de ton entreprise.")
    if world_inflation >= 6.0:
        _log("L'inflation est élevée : le coût de la vie augmente.")
    if world_tech >= 5:
        _log("Les nouvelles technologies transforment progressivement les métiers et les formations.")

func _live_year() -> void:
    if not active_world_event.is_empty() or year_report_pending:
        return
    age += 1
    year += 1
    if prison_years > 0:
        prison_years -= 1
        _log("Tu purges une année de ta peine. Années restantes : "+str(prison_years)+".")
    _generate_world_news()
    _simulate_living_world()
    _age_family_generation()
    _resolve_world_event_if_needed()
    var monthly_business_net := 0
    if business != "":
        var variation := randf_range(0.75, 1.25)
        var gross := int(round(business_monthly_profit * variation * float(world_economy) / 100.0))
        var payroll := business_employees * 1650
        var associate_share := int(round(max(0, gross - payroll) * business_associates * 0.10))
        monthly_business_net = gross - payroll - associate_share - int(business_debt * 0.01)
        if monthly_business_net < 0:
            business_debt += abs(monthly_business_net) * 12
            _log("Année difficile pour " + business + " : l'entreprise perd de l'argent. Dette professionnelle en hausse.")
        else:
            money += monthly_business_net * 12
            _log("Bilan de " + business + " : bénéfice net annuel de " + _money_text(monthly_business_net * 12) + " € après salaires et charges.")
        if business_debt >= max(15000, business_monthly_profit * 18):
            _log("Faillite : les dettes sont devenues trop importantes. Ton entreprise ferme.")
            business = ""
            business_monthly_profit = 0
            business_employees = 0
            business_associates = 0
            business_level = 1
            business_debt = 0
        elif randf_range(0.0, 1.0) < 0.06:
            business_monthly_profit = int(round(business_monthly_profit * 1.15))
            _log("Bonne nouvelle : un nouveau contrat augmente le chiffre d'affaires potentiel de ton entreprise.")
    for rental_index in range(rental_properties.size()):
        var rental: Dictionary = rental_properties[rental_index]
        if not bool(rental.get("tenant", false)):
            continue
        var rent_amount := int(rental.get("rent", 0))
        var event_roll := randi_range(1, 100)
        if event_roll <= 58:
            money += rent_amount * 12
            rental["status"] = "Locataire à jour"
            _log(str(rental.get("tenant_name", "Ton locataire")) + " a payé toute l'année : +" + _money_text(rent_amount * 12) + " €.")
        elif event_roll <= 73:
            rental["arrears"] = int(rental.get("arrears", 0)) + rent_amount * 3
            rental["missed_payments"] = int(rental.get("missed_payments", 0)) + 3
            rental["status"] = "Trois mois d'impayés"
            _log(str(rental.get("tenant_name", "Ton locataire")) + " a trois mois de loyers impayés.")
        elif event_roll <= 86:
            rental["condition"] = max(0, int(rental.get("condition", 100)) - 20)
            rental["status"] = "Dégradations constatées"
            _log(str(rental.get("tenant_name", "Ton locataire")) + " a dégradé le logement. Des réparations sont nécessaires.")
        else:
            rental["status"] = "Locataire exemplaire"
            rental["kindness"] = min(100, int(rental.get("kindness", 50)) + 5)
            money += rent_amount * 12
            _log(str(rental.get("tenant_name", "Ton locataire")) + " est exemplaire et a payé toute l'année.")
        if int(rental.get("condition", 100)) < 45:
            rental["status"] = "Logement à rénover"
        rental_properties[rental_index] = rental
    if property_manager:
        var management_fee := rental_properties.size() * 35 * 12
        money -= management_fee
        _log("Ton gestionnaire immobilier a géré le portefeuille. Honoraires annuels : " + _money_text(management_fee) + " €.")
        for rental_index in range(rental_properties.size()):
            var managed: Dictionary = rental_properties[rental_index]
            if bool(managed.get("tenant", false)) and int(managed.get("missed_payments", 0)) > 0 and randi_range(1, 100) <= 65:
                managed["arrears"] = max(0, int(managed.get("arrears", 0)) - int(managed.get("rent", 0)))
                managed["status"] = "Gestionnaire : relance effectuée"
            rental_properties[rental_index] = managed
    if mafia_rank != "Aucun" and mafia_rank != "Ancien membre":
        if mafia_heat >= 70 and randi_range(1, 100) <= 25:
            mafia_heat = max(0, mafia_heat - 20)
            mafia_respect = max(0, mafia_respect - 8)
            money = max(0, money - 1500)
            _log("Événement judiciaire : ton personnage est arrêté dans cette histoire fictive. Tu perds du temps, de l'argent et une partie de ton influence.")
        elif randi_range(1, 100) <= 20:
            mafia_respect = min(100, mafia_respect + 5)
            _log("Une intrigue narrative renforce ta réputation dans l'organisation.")
        _update_mafia_rank()
    nutrition = max(0, nutrition - 28)
    hygiene = max(0, hygiene - 22)
    social_need = max(0, social_need - 14)
    if nutrition < 20:
        health = max(0, health - 8)
        happiness = max(0, happiness - 5)
        _log("Tu as trop négligé ton alimentation cette année. Ta santé et ton moral en souffrent.")
    if hygiene < 20:
        health = max(0, health - 4)
        _log("Tu as négligé ton hygiène et ton bien-être. Ta santé en pâtit.")
    if social_need < 20:
        happiness = max(0, happiness - 7)
        relationship = max(0, relationship - 4)
        _log("Tu as manqué de contacts sociaux cette année. Tu te sens isolé(e).")
    var salary_before := salary
    if job != "Aucun" and randf_range(0.0, 1.0) < 0.18:
        salary = int(round(salary * 1.05))
        _log("Promotion ou augmentation : ton salaire mensuel passe de %d € à %d €." % [salary_before, salary])
    elif job != "Aucun" and randf_range(0.0, 1.0) < 0.035:
        salary = int(round(salary * 1.12))
        _log("Belle promotion professionnelle ! Ton salaire mensuel augmente de 12 %% et atteint %d €." % salary)
    var income := salary * 12
    var costs := int(round(monthly_cost * 12 * (1.0 + world_inflation / 100.0)))
    money += income - costs
    energy = min(100, energy + 25)
    if age >= 18 and housing == "Chez la famille":
        happiness = min(100, happiness + 1)
    if money < 0:
        happiness = max(0, happiness - 8)
    if age == 3: _log("Tu fais tes premiers pas vers l'école maternelle.")
    elif age == 6: _log("Tu entres à l'école primaire.")
    elif age == 11: _log("Tu entres au collège.")
    elif age == 15: _log("Tu entres au lycée.")
    elif age == 18: _log("Tu deviens majeur. De nouvelles possibilités s'ouvrent.")
    elif age == 60: _log("Tu atteins une nouvelle étape de ta vie.")
    else: _log("Une année s'est écoulée. Revenus salariés : %d €, dépenses personnelles : %d €." % [income, costs])
    if age >= 80 and randi_range(1, 100) <= 12:
        health = max(0, health - 5)
        _log("Avec l'âge, ta santé demande davantage d'attention.")
    year_report_text = "Année " + str(year) + " • " + str(age) + " ans\nRevenus du travail : " + _money_text(income) + " €\nDépenses annuelles : " + _money_text(costs) + " €\nActualité : " + latest_world_news + "\nSolde disponible : " + _money_text(money) + " €."
    year_report_pending = true
    _save_game()
    _build_ui()

func _daily_meal() -> void:
    if money < 8:
        _log("Tu n'as pas assez d'argent pour acheter de quoi préparer un repas.")
        _save_game()
        _build_ui()
        return
    money -= 8
    nutrition = clampi(nutrition + 38, 0, 100)
    happiness = clampi(happiness + 2, 0, 100)
    _log("Tu as préparé un repas équilibré. Satiété +38, dépenses : 8 €.")
    _save_game()
    _build_ui()


func _daily_hygiene() -> void:
    hygiene = clampi(hygiene + 40, 0, 100)
    happiness = clampi(happiness + 2, 0, 100)
    _log("Tu as pris une douche et soigné ton hygiène. Tu te sens mieux.")
    _save_game()
    _build_ui()


func _daily_social() -> void:
    social_need = clampi(social_need + 35, 0, 100)
    happiness = clampi(happiness + 5, 0, 100)
    relationship = clampi(relationship + 2, 0, 100)
    _log("Tu as pris du temps pour discuter avec tes proches.")
    _save_game()
    _build_ui()


func _daily_sleep() -> void:
    energy = clampi(energy + 35, 0, 100)
    health = clampi(health + 1, 0, 100)
    _log("Tu as pris le temps de bien dormir. Ton énergie remonte.")
    _save_game()
    _build_ui()


func _activity(label: String, energy_change: int, health_change: int, happiness_change: int) -> void:
    energy = clampi(energy + energy_change, 0, 100)
    health = clampi(health + health_change, 0, 100)
    happiness = clampi(happiness + happiness_change, 0, 100)
    _log(label + ". Tes caractéristiques ont évolué.")
    _save_game()
    _build_ui()

func _read_book() -> void:
    energy = max(0, energy - 10)
    education += 1
    happiness = min(100, happiness + 2)
    _log("Tu as lu et développé tes connaissances. Niveau d'études : " + str(education) + ".")
    _save_game()
    _build_ui()

func _study() -> void:
    if energy < 12:
        _log("Tu es trop fatigué pour étudier efficacement.")
    else:
        energy -= 12
        education += 1
        _log("Tu as progressé dans tes études. Niveau : " + str(education) + ".")
    _save_game()
    _build_ui()

func _training() -> void:
    if money >= 450:
        money -= 450
        education += 1
        _log("Tu as suivi une formation professionnelle.")
        _save_game()
        _build_ui()

func _higher_education() -> void:
    if money >= 900:
        money -= 900
        education += 2
        _log("Tu as validé un cycle d'études supérieures.")
        _save_game()
        _build_ui()

func _choose_job(item: Dictionary) -> void:
    var required_age := int(item.get("min_age", 18))
    var required_study := int(item.get("study", 0))
    if age < 16 or age < required_age or education < required_study:
        _log("Tu ne remplis pas encore les conditions pour exercer ce métier. Reviens quand tu auras l’âge et la formation requis.")
        _save_game()
        _build_ui()
        return
    job = str(item.name)
    salary = int(item.salary)
    _log("Tu as obtenu un poste de " + job + " avec un salaire de " + str(salary) + " € net par mois.")
    _save_game()
    _build_ui()

func _quit_job() -> void:
    job = "Aucun"
    salary = 0
    _log("Tu as quitté ton emploi.")
    _save_game()
    _build_ui()

func _job_field() -> String:
    for item in JOBS:
        if item.name == job: return str(item.field)
    return "Aucun"

func _choose_housing(item: Dictionary) -> void:
    housing = str(item.name)
    monthly_cost = int(item.cost)
    _log("Tu as choisi le logement : " + housing + ". Charge mensuelle : " + str(monthly_cost) + " €.")
    _save_game()
    _build_ui()

func _housing_cost() -> int:
    return monthly_cost

func _start_business() -> void:
    money -= 500
    business = "Petite entreprise indépendante"
    _log("Tu as créé ton activité indépendante.")
    _save_game()
    _build_ui()

func _grow_business() -> void:
    if money < 1000 or business == "":
        return
    money -= 1000
    business_level += 1
    business_monthly_profit = int(round(business_monthly_profit * 1.18))
    _log("Investissement réussi : ton entreprise passe au niveau %d. Son potentiel de bénéfice augmente." % business_level)
    _save_game()
    _build_ui()

func _hire_employee() -> void:
    if money < 500 or business == "" or business_employees >= 30:
        return
    money -= 500
    business_employees += 1
    business_monthly_profit += 2300
    _log("Tu as recruté un salarié. Il augmente la capacité de l'entreprise, mais ajoute 1 650 € de salaire et charges par mois.")
    _save_game()
    _build_ui()

func _add_associate() -> void:
    if money < 2000 or business == "" or business_associates >= 3:
        return
    money -= 2000
    business_associates += 1
    business_monthly_profit = int(round(business_monthly_profit * 1.12))
    _log("Un associé rejoint ton entreprise. Il apporte du soutien et du potentiel de développement, en échange d'une part des bénéfices.")
    _save_game()
    _build_ui()

func _repay_business_debt() -> void:
    if business_debt < 1000 or money < 1000:
        return
    money -= 1000
    business_debt -= 1000
    _log("Tu as remboursé 1 000 € de dette professionnelle.")
    _save_game()
    _build_ui()

func _save_100() -> void:
    money -= 100
    _log("Tu as placé 100 € de côté. Cette somme reste dans ton épargne disponible.")
    _save_game()
    _build_ui()

func _save_500() -> void:
    money -= 500
    _log("Tu as placé 500 € de côté.")
    _save_game()
    _build_ui()

func _purchase(label: String, cost: int) -> void:
    money -= cost
    _log(label + " : -" + str(cost) + " €.")
    _save_game()
    _build_ui()

func _pay_bills() -> void:
    var due := monthly_cost
    if money >= due:
        money -= due
        _log("Tu as payé " + str(due) + " € de charges.")
    else:
        _log("Fonds insuffisants pour payer les charges.")
    _save_game()
    _build_ui()

func _spend_activity(label: String, cost: int, joy: int) -> void:
    if money >= cost:
        money -= cost
        happiness = min(100, happiness + joy)
        _log(label + " : -" + str(cost) + " €. Tu as passé un bon moment.")
    else:
        _log("Tu n'as pas assez d'argent pour cette activité.")
    _save_game()
    _build_ui()

func _see_friends() -> void:
    if money >= 20:
        money -= 20
        happiness = min(100, happiness + 10)
        relationship = min(100, relationship + 3)
        _log("Tu as passé du temps avec tes amis.")
    else:
        _log("Tu n'as pas assez d'argent pour cette sortie.")
    _save_game()
    _build_ui()

func _healthcare() -> void:
    if money >= 45:
        money -= 45
        health = min(100, health + 12)
        _log("Tu as pris soin de ta santé.")
    else:
        _log("Tu n'as pas assez d'argent pour cette dépense.")
    _save_game()
    _build_ui()

func _relationship_action(label: String, points: int) -> void:
    relationship = min(100, relationship + points)
    happiness = min(100, happiness + 3)
    _log(label + ". Les liens familiaux se renforcent.")
    _save_game()
    _build_ui()

func _help_relative() -> void:
    money -= 50
    relationship = min(100, relationship + 8)
    _log("Tu as aidé financièrement un proche avec 50 €.")
    _save_game()
    _build_ui()

func _gift_relative() -> void:
    money -= 40
    relationship = min(100, relationship + 6)
    happiness = min(100, happiness + 4)
    _log("Tu as offert un cadeau à un proche.")
    _save_game()
    _build_ui()

func _gift_partner() -> void:
    if money < 40 or partner == "Célibataire": return
    money -= 40
    partner_affection = min(100, partner_affection + 12)
    happiness = min(100, happiness + 5)
    _log("Tu as offert un cadeau à " + partner_name + ".")
    _save_game()
    _build_ui()

func _commit_partner() -> void:
    if partner_affection < 55: return
    if partner == "En couple":
        partner = "Fiancé(e)"
        _log("Vous vous êtes fiancés.")
    elif partner == "Fiancé(e)":
        partner = "Marié(e)"
        _log("Vous vous êtes mariés.")
    _save_game()
    _build_ui()

func _reconcile_partner() -> void:
    partner_affection = min(100, partner_affection + 15)
    relationship = min(100, relationship + 5)
    _log("Vous avez discuté et apaisé les tensions.")
    _save_game()
    _build_ui()

func _friends_outing() -> void:
    if money < 60 or friends <= 0: return
    money -= 60
    happiness = min(100, happiness + 12)
    _log("Tu as organisé une sortie avec tes amis.")
    _save_game()
    _build_ui()

func _join_mafia() -> void:
    if age < 18 or mafia_rank != "Aucun": return
    mafia_rank = "Associé"
    mafia_respect = 10
    mafia_influence = 5
    mafia_heat = 8
    _log("Dans cet univers fictif, tu entres dans une organisation criminelle au rang d'associé.")
    _save_game()
    _build_ui()

func _mafia_loyalty() -> void:
    mafia_respect = min(100, mafia_respect + 12)
    mafia_heat = min(100, mafia_heat + 3)
    _update_mafia_rank()
    _log("Ta loyauté te fait gagner du respect.")
    _save_game()
    _build_ui()

func _mafia_network() -> void:
    if money < 500: return
    money -= 500
    mafia_influence = min(100, mafia_influence + 12)
    mafia_heat = min(100, mafia_heat + 5)
    _update_mafia_rank()
    _log("Ton influence grandit, ainsi que l'attention des autorités.")
    _save_game()
    _build_ui()

func _mafia_recruit() -> void:
    if money < 1000 or mafia_crew >= 20: return
    money -= 1000
    mafia_crew += 1
    mafia_respect = min(100, mafia_respect + 4)
    _update_mafia_rank()
    _log("Un nouveau personnage rejoint ton équipe fictive.")
    _save_game()
    _build_ui()

func _mafia_lay_low() -> void:
    mafia_heat = max(0, mafia_heat - 15)
    mafia_respect = max(0, mafia_respect - 2)
    _log("Tu prends tes distances. La pression policière diminue.")
    _save_game()
    _build_ui()

func _leave_mafia() -> void:
    mafia_rank = "Ancien membre"
    mafia_crew = 0
    mafia_heat = max(0, mafia_heat - 20)
    _log("Tu quittes l'organisation et reconstruis une vie normale.")
    _save_game()
    _build_ui()

func _update_mafia_rank() -> void:
    if mafia_respect >= 90 and mafia_influence >= 85 and mafia_crew >= 12:
        mafia_rank = "Parrain"
    elif mafia_respect >= 75 and mafia_influence >= 65 and mafia_crew >= 8:
        mafia_rank = "Boss"
    elif mafia_respect >= 60 and mafia_influence >= 50 and mafia_crew >= 5:
        mafia_rank = "Sous-chef"
    elif mafia_respect >= 45 and mafia_influence >= 35 and mafia_crew >= 3:
        mafia_rank = "Caporegime"
    elif mafia_respect >= 25 and mafia_influence >= 15:
        mafia_rank = "Soldat"
    elif mafia_respect >= 10:
        mafia_rank = "Associé"

func _meet_someone() -> void:
    if partner == "Célibataire":
        partner = "En couple"
        var possible_names := ["Lina", "Emma", "Manon", "Camille", "Chloé", "Sarah", "Julie"]
        partner_name = possible_names[randi_range(0, possible_names.size() - 1)]
        partner_affection = 25
        relationship = min(100, relationship + 10)
        _log("Tu as rencontré " + partner_name + ". Une histoire commence.")
    else:
        _log("Tu es déjà en couple. Prends soin de ta relation.")
    _save_game()
    _build_ui()

func _date_partner() -> void:
    money -= 30
    relationship = min(100, relationship + 12)
    partner_affection = min(100, partner_affection + 10)
    happiness = min(100, happiness + 8)
    _log("Tu as organisé un rendez-vous avec " + partner_name + ".")
    _save_game()
    _build_ui()

func _have_child() -> void:
    children += 1
    happiness = min(100, happiness + 8)
    monthly_cost += 120
    _log("Un enfant est arrivé dans ta famille. Les dépenses mensuelles augmentent de 120 €.")
    _save_game()
    _build_ui()

func _make_friend() -> void:
    friends += 1
    var names := ["Maxime", "Thomas", "Nathan", "Léo", "Enzo", "Julie", "Lina", "Manon", "Sarah", "Camille"]
    var new_friend: String = str(names[randi_range(0, names.size() - 1)])
    friend_names.append(new_friend)
    relationship = min(100, relationship + 4)
    _log("Tu as rencontré " + new_friend + " et créé une amitié.")
    _save_game()
    _build_ui()

func _buy_car() -> void:
    money -= 4500
    car = "Voiture d'occasion"
    monthly_cost += 90
    _log("Tu as acheté une voiture d'occasion. Prévois son entretien et son assurance.")
    _save_game()
    _build_ui()

func _sell_car() -> void:
    money += 2000
    car = "Aucun véhicule"
    monthly_cost = max(0, monthly_cost - 90)
    _log("Tu as vendu ton véhicule.")
    _save_game()
    _build_ui()

func _ask_family_money() -> void:
    money += 100
    relationship = max(0, relationship - 2)
    _log("Un proche t'a prêté 100 €. Pense à le rembourser.")
    _save_game()
    _build_ui()

func _change_name() -> void:
    var dialog := AcceptDialog.new()
    dialog.title = "Ton prénom"
    var edit := LineEdit.new()
    edit.text = character_name
    edit.placeholder_text = "Entre ton prénom"
    dialog.add_child(edit)
    dialog.confirmed.connect(func():
        if edit.text.strip_edges() != "":
            character_name = edit.text.strip_edges()
            _log("Ton personnage s'appelle désormais " + character_name + ".")
            _save_game()
            _build_ui()
    )
    add_child(dialog)
    dialog.popup_centered(Vector2i(320, 150))


func _deep_date() -> void:
    if partner == "Célibataire" or money < 120: return
    money -= 120
    partner_affection = min(100, partner_affection + 18)
    relationship = min(100, relationship + 12)
    happiness = min(100, happiness + 10)
    _log("Un grand rendez-vous renforce ta relation avec " + partner_name + ".")
    _save_game()
    _build_ui()

func _relationship_project() -> void:
    if partner == "Célibataire": return
    var success := randi_range(1, 100) <= int((partner_affection + relationship) / 2)
    if success:
        partner_affection = min(100, partner_affection + 10)
        relationship = min(100, relationship + 8)
        _log("Vous avez défini un projet commun et renforcé votre confiance.")
    else:
        relationship = max(0, relationship - 8)
        _log("Vous n'êtes pas d'accord sur votre avenir. La discussion sera à reprendre.")
    _save_game()
    _build_ui()

func _relationship_crisis() -> void:
    if partner == "Célibataire": return
    relationship_history.append({"year":year,"event":"Crise avec "+partner_name})
    partner_affection = max(0, partner_affection - 12)
    relationship = max(0, relationship - 10)
    if partner_affection <= 10:
        partner = "Célibataire"
        partner_name = ""
        _log("La relation prend fin après une crise.")
    else:
        _log("Une crise de couple survient. Il faudra reconstruire la confiance.")
    _save_game()
    _build_ui()

func _prepare_heir() -> void:
    if children <= 0 or money < 500: return
    money -= 500
    family_heir_index = 0
    _log("Tu as préparé la transmission de ton patrimoine à la prochaine génération.")
    _save_game()
    _build_ui()

func _play_as_heir() -> void:
    if children <= 0: return
    var heir: Dictionary = {}
    for member in family_tree:
        if str(member.get("role","")) == "Enfant" and bool(member.get("alive",true)):
            heir = member
            break
    if heir.is_empty():
        _log("Aucun enfant vivant n'est disponible pour poursuivre cette histoire.")
    elif int(heir.get("age",0)) < 18:
        _log("Ton héritier doit avoir au moins 18 ans pour prendre la relève.")
    else:
        character_name = str(heir.get("name","Héritier"))
        age = int(heir.get("age",18))
        money = int(money * 0.5)
        health = 100
        happiness = 70
        family_heir_index = int(heir.get("index",0))
        _log("Nouvelle génération : "+character_name+" prend la relève. Une nouvelle vie commence. Le patrimoine familial, les biens immobiliers, les entreprises et les collections sont transmis avec la succession.")
    _save_game()
    _build_ui()

func _visit_country(country: String, destination: String, cost: int) -> void:
    if money < cost or age < 1: return
    money -= cost
    happiness = min(100,happiness+22)
    energy = min(100,energy+10)
    travel_skill += 1
    if not visited_countries.has(country): visited_countries.append(country)
    travel_history.append({"year":year,"destination":destination,"country":country})
    _log("Voyage à "+destination+", "+country+". Ton expérience internationale progresse.")
    _save_game()
    _build_ui()

func _political_join() -> void:
    if age < 18 or political_role != "Aucun" or money < 100: return
    money -= 100
    political_role = "Militant local"
    political_support = 10
    _log("Tu rejoins un mouvement politique local et commences à te faire connaître.")
    _save_game()
    _build_ui()

func _political_campaign() -> void:
    if political_role == "Aucun" or money < 500: return
    money -= 500
    political_campaigns += 1
    political_support = min(100,political_support+randi_range(8,18))
    _log("Ta campagne rencontre "+("un bon accueil." if political_support >= 50 else "un accueil encore modeste."))
    _save_game()
    _build_ui()

func _political_election() -> void:
    if political_role == "Aucun" or political_campaigns <= 0: return
    var chance := clampi(20+political_support,10,90)
    if randi_range(1,100) <= chance:
        if political_role == "Militant local": political_role = "Conseiller municipal"
        elif political_role == "Conseiller municipal": political_role = "Maire"
        elif political_role == "Maire": political_role = "Député"
        else: political_role = "Chef du gouvernement"
        political_support = min(100,political_support+10)
        _log("Victoire électorale ! Tu deviens "+political_role+".")
    else:
        political_support = max(0,political_support-5)
        _log("Tu perds l'élection. Tu pourras retenter ta chance.")
    political_campaigns = 0
    _save_game()
    _build_ui()

func _commit_offence() -> void:
    if age < 16 or prison_years > 0: return
    var offence: String = ["Dégradation de biens","Fraude","Vol fictif"][randi_range(0,2)]
    var caught := randi_range(1,100) <= 55
    if caught:
        var sentence := randi_range(1,4)
        prison_years += sentence
        criminal_record.append({"year":year,"offence":offence,"sentence":sentence})
        happiness = max(0,happiness-15)
        _log("Tu es condamné pour "+offence+". Peine : "+str(sentence)+" an(s) de prison.")
    else:
        money += randi_range(100,700)
        fame_scandals += 1
        _log("L'affaire de "+offence+" n'est pas élucidée, mais le risque de conséquences demeure.")
    _save_game()
    _build_ui()

func _request_release() -> void:
    if prison_years <= 0: return
    if randi_range(1,100) <= 35:
        prison_years = 0
        _log("Ta demande de libération conditionnelle est acceptée.")
    else:
        _log("Ta demande de libération conditionnelle est refusée.")
    _save_game()
    _build_ui()

func _collect_vehicle() -> void:
    if money < 8000: return
    money -= 8000
    var names := ["Coupé classique","Berline de collection","4x4 vintage","Sportive de collection"]
    var item := str(names[randi_range(0,names.size()-1)])
    vehicle_collection.append(item)
    _log("Tu ajoutes "+item+" à ta collection de véhicules.")
    _save_game()
    _build_ui()

func _collect_object() -> void:
    if money < 1500: return
    money -= 1500
    var names := ["Montre ancienne","Tableau original","Objet d'art","Pièce de monnaie rare","Antiquité"]
    var item := str(names[randi_range(0,names.size()-1)])
    var value := randi_range(900,4500)
    var rarities := ["Commun", "Rare", "Très rare", "Légendaire"]
    var rarity := str(rarities[randi_range(0, rarities.size() - 1)])
    if rarity == "Très rare": value *= 3
    elif rarity == "Légendaire": value *= 8
    collection_items.append({"name":item,"value":value,"rarity":rarity,"acquired_year":year})
    _log("Tu as acquis "+item+" pour ta collection.")
    _save_game()
    _build_ui()

func _fame_sponsor() -> void:
    if fame < 75: return
    fame_sponsorships += 1
    var payment := fame * randi_range(3,8)
    money += payment
    _log("Contrat publicitaire signé : "+_money_text(payment)+" €. Total des contrats : "+str(fame_sponsorships)+".")
    _save_game()
    _build_ui()

func _fame_reputation() -> void:
    if fame_scandals <= 0: return
    money = max(0,money-300)
    fame_scandals = max(0,fame_scandals-1)
    fame = max(0,fame-5)
    _log("Tu as présenté des excuses publiques et tenté de restaurer ton image.")
    _save_game()
    _build_ui()

func _train_business_team() -> void:
    if business == "" or business_employees <= 0 or money < 1200: return
    money -= 1200
    business_monthly_profit = int(round(business_monthly_profit*1.08))
    _log("La formation de l'équipe améliore la productivité de "+business+".")
    _save_game()
    _build_ui()

func _business_marketing() -> void:
    if business == "" or money < 2000: return
    money -= 2000
    business_monthly_profit = int(round(business_monthly_profit*1.12))
    _log("La campagne marketing augmente le potentiel de bénéfice de "+business+".")
    _save_game()
    _build_ui()

func _log(message: String) -> void:
    journal.push_front({"year": year, "text": message})
    if journal.size() > 40:
        journal.pop_back()

func _money_text(value: int) -> String:
    return String.num_int64(value)

func _save_game() -> void:
    var data := {
        "age": age, "year": year, "money": money, "job": job, "salary": salary,
        "fame": fame, "fame_followers": fame_followers, "fame_path": fame_path,
        "relationship_history": relationship_history, "family_heir_index": family_heir_index, "political_role": political_role, "political_support": political_support, "political_campaigns": political_campaigns, "criminal_record": criminal_record, "prison_years": prison_years, "fame_sponsorships": fame_sponsorships, "fame_scandals": fame_scandals, "collection_items": collection_items, "visited_countries": visited_countries, "travel_skill": travel_skill, "world_event_count": world_event_count, "last_world_event": last_world_event, 
        "housing": housing, "character_name": character_name, "education": education,
        "health": health, "happiness": happiness, "energy": energy, "nutrition": nutrition, "hygiene": hygiene, "social_need": social_need,
        "relationship": relationship, "partner": partner, "partner_name": partner_name, "partner_affection": partner_affection, "friend_names": friend_names, "mafia_rank": mafia_rank, "mafia_respect": mafia_respect, "mafia_influence": mafia_influence, "mafia_crew": mafia_crew, "mafia_heat": mafia_heat, "children": children,
        "friends": friends, "car": car, "business": business, "business_monthly_profit": business_monthly_profit, "business_employees": business_employees, "business_associates": business_associates, "business_level": business_level, "business_debt": business_debt,
        "monthly_cost": monthly_cost, "journal": journal, "world_economy": world_economy, "world_inflation": world_inflation, "world_tech": world_tech, "world_climate": world_climate, "latest_world_news": latest_world_news, "world_news_history": world_news_history, "owned_properties": owned_properties, "rental_properties": rental_properties,
        "world_population": world_population, "world_cities": world_cities, "active_world_event": active_world_event, "family_tree": family_tree, "travel_history": travel_history, "current_city": current_city, "city_development": city_development, "city_housing_index": city_housing_index, "insurance_level": insurance_level,
        "year_report_pending": year_report_pending, "year_report_text": year_report_text, "pets": pets, "zoo_open": zoo_open, "zoo_level": zoo_level, "zoo_animals": zoo_animals, "zoo_visitors": zoo_visitors,
        "vehicle_collection": vehicle_collection, "vehicle_museum_open": vehicle_museum_open, "museum_ticket_price": museum_ticket_price, "museum_visitors": museum_visitors,
        "flea_market_inventory": flea_market_inventory, "antique_shop_open": antique_shop_open, "auction_lots": auction_lots, "appraisal_skill": appraisal_skill, "school_establishment": school_establishment, "university_name": university_name, "education_specialty": education_specialty, "real_estate_agency": real_estate_agency, "property_manager": property_manager, "agency_level": agency_level, "legal_cases": legal_cases, "character_gender": character_gender, "character_skin": character_skin, "character_hair_style": character_hair_style, "character_hair_color": character_hair_color, "character_eye_color": character_eye_color, "character_body_type": character_body_type, "character_clothing_style": character_clothing_style, "character_accessory": character_accessory, "birthplace": birthplace, "family_background": family_background, "character_created": character_created
    }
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
        fame = clampi(int(parsed.get("fame", 0)), 0, 1000)
        fame_followers = max(0, int(parsed.get("fame_followers", 0)))
        fame_path = str(parsed.get("fame_path", "Aucun"))
        relationship_history = parsed.get("relationship_history", [])
        family_heir_index = int(parsed.get("family_heir_index", -1))
        political_role = str(parsed.get("political_role", "Aucun"))
        political_support = clampi(int(parsed.get("political_support", 0)), 0, 100)
        political_campaigns = int(parsed.get("political_campaigns", 0))
        criminal_record = parsed.get("criminal_record", [])
        prison_years = max(0, int(parsed.get("prison_years", 0)))
        fame_sponsorships = int(parsed.get("fame_sponsorships", 0))
        fame_scandals = int(parsed.get("fame_scandals", 0))
        collection_items = parsed.get("collection_items", [])
        visited_countries = parsed.get("visited_countries", [])
        travel_skill = int(parsed.get("travel_skill", 0))
        world_event_count = int(parsed.get("world_event_count", 0))
        last_world_event = str(parsed.get("last_world_event", ""))
        year = int(parsed.get("year", 2026))
        money = int(parsed.get("money", 0))
        job = str(parsed.get("job", "Aucun"))
        salary = int(parsed.get("salary", 0))
        if age < 16:
            job = "Aucun"
            salary = 0
        housing = str(parsed.get("housing", "Chez la famille"))
        character_name = str(parsed.get("character_name", "Alex"))
        character_gender = str(parsed.get("character_gender", "Garçon"))
        character_skin = str(parsed.get("character_skin", "Clair"))
        character_hair_style = str(parsed.get("character_hair_style", "Court"))
        character_hair_color = str(parsed.get("character_hair_color", "Brun"))
        character_eye_color = str(parsed.get("character_eye_color", "Marron"))
        character_body_type = str(parsed.get("character_body_type", "Moyenne"))
        character_clothing_style = str(parsed.get("character_clothing_style", "Décontracté"))
        character_accessory = str(parsed.get("character_accessory", "Aucun"))
        birthplace = str(parsed.get("birthplace", "France"))
        family_background = str(parsed.get("family_background", "Famille modeste"))
        character_created = bool(parsed.get("character_created", true))
        education = int(parsed.get("education", 0))
        health = int(parsed.get("health", 100))
        happiness = int(parsed.get("happiness", 75))
        energy = int(parsed.get("energy", 100))
        nutrition = clampi(int(parsed.get("nutrition", 75)), 0, 100)
        hygiene = clampi(int(parsed.get("hygiene", 80)), 0, 100)
        social_need = clampi(int(parsed.get("social_need", 60)), 0, 100)
        relationship = int(parsed.get("relationship", 50))
        partner = str(parsed.get("partner", "Célibataire"))
        partner_name = str(parsed.get("partner_name", ""))
        partner_affection = int(parsed.get("partner_affection", 0))
        friend_names = parsed.get("friend_names", [])
        mafia_rank = str(parsed.get("mafia_rank", "Aucun"))
        mafia_respect = int(parsed.get("mafia_respect", 0))
        mafia_influence = int(parsed.get("mafia_influence", 0))
        mafia_crew = int(parsed.get("mafia_crew", 0))
        mafia_heat = int(parsed.get("mafia_heat", 0))
        children = int(parsed.get("children", 0))
        friends = int(parsed.get("friends", 2))
        car = str(parsed.get("car", "Aucun véhicule"))
        business = str(parsed.get("business", ""))
        business_monthly_profit = int(parsed.get("business_monthly_profit", 0))
        business_employees = int(parsed.get("business_employees", 0))
        business_associates = int(parsed.get("business_associates", 0))
        business_level = int(parsed.get("business_level", 1))
        business_debt = int(parsed.get("business_debt", 0))
        monthly_cost = int(parsed.get("monthly_cost", 0))
        world_economy = int(parsed.get("world_economy", 100))
        world_inflation = float(parsed.get("world_inflation", 2.0))
        world_tech = int(parsed.get("world_tech", 1))
        world_climate = int(parsed.get("world_climate", 0))
        latest_world_news = str(parsed.get("latest_world_news", "Le monde attend ses prochains grands changements."))
        world_news_history = parsed.get("world_news_history", [])
        owned_properties = parsed.get("owned_properties", [])
        rental_properties = parsed.get("rental_properties", [])
        world_population = parsed.get("world_population", [])
        world_cities = parsed.get("world_cities", [])
        active_world_event = parsed.get("active_world_event", {})
        family_tree = parsed.get("family_tree", [])
        travel_history = parsed.get("travel_history", [])
        current_city = str(parsed.get("current_city", "Laragne-Montéglin"))
        city_development = int(parsed.get("city_development", 50))
        city_housing_index = int(parsed.get("city_housing_index", 100))
        insurance_level = int(parsed.get("insurance_level", 0))
        year_report_pending = bool(parsed.get("year_report_pending", false))
        year_report_text = str(parsed.get("year_report_text", ""))
        pets = parsed.get("pets", [])
        zoo_open = bool(parsed.get("zoo_open", false))
        zoo_level = int(parsed.get("zoo_level", 0))
        zoo_animals = parsed.get("zoo_animals", [])
        zoo_visitors = int(parsed.get("zoo_visitors", 0))
        vehicle_collection = parsed.get("vehicle_collection", [])
        vehicle_museum_open = bool(parsed.get("vehicle_museum_open", false))
        museum_ticket_price = int(parsed.get("museum_ticket_price", 12))
        museum_visitors = int(parsed.get("museum_visitors", 0))
        flea_market_inventory = parsed.get("flea_market_inventory", [])
        antique_shop_open = bool(parsed.get("antique_shop_open", false))
        auction_lots = parsed.get("auction_lots", [])
        appraisal_skill = int(parsed.get("appraisal_skill", 0))
        school_establishment = str(parsed.get("school_establishment", "Aucun établissement"))
        university_name = str(parsed.get("university_name", "Aucune université"))
        education_specialty = str(parsed.get("education_specialty", "Général"))
        real_estate_agency = bool(parsed.get("real_estate_agency", false))
        property_manager = bool(parsed.get("property_manager", false))
        agency_level = int(parsed.get("agency_level", 0))
        legal_cases = parsed.get("legal_cases", [])
        var saved_journal = parsed.get("journal", [])
        for entry in saved_journal:
            if entry is Dictionary:
                journal.append(entry)
            else:
                journal.append({"year": year, "text": str(entry)})


func _check_for_updates(show_dialog: bool = true) -> void:
    if _update_request_active:
        return
    _update_request_active = true
    var request := HTTPRequest.new()
    request.timeout = 12.0
    add_child(request)
    request.request_completed.connect(_on_update_check_completed.bind(show_dialog, request))
    var headers := PackedStringArray([
        "Accept: application/vnd.github+json",
        "User-Agent: LIFE-PATH-Android"
    ])
    var error := request.request(LATEST_RELEASE_API, headers)
    if error != OK:
        _update_request_active = false
        request.queue_free()
        if show_dialog:
            _show_update_message("Vérification impossible", "Impossible de contacter GitHub. Vérifie ta connexion internet.")


func _on_update_check_completed(result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray, show_dialog: bool, request: HTTPRequest) -> void:
    _update_request_active = false
    request.queue_free()
    if result != HTTPRequest.RESULT_SUCCESS or response_code != 200:
        if show_dialog:
            _show_update_message("Mise à jour", "Aucune version publique n'est disponible pour le moment, ou GitHub est inaccessible.")
        return
    var parsed: Variant = JSON.parse_string(body.get_string_from_utf8())
    if not parsed is Dictionary:
        if show_dialog:
            _show_update_message("Mise à jour", "La réponse de GitHub n'a pas pu être lue.")
        return
    var release: Dictionary = parsed
    var latest_version := str(release.get("tag_name", "")).trim_prefix("v")
    if latest_version.is_empty():
        if show_dialog:
            _show_update_message("Mise à jour", "La dernière version publiée ne possède pas de numéro valide.")
        return
    if _is_newer_version(latest_version, APP_VERSION):
        var release_notes := str(release.get("body", "")).strip_edges()
        if release_notes.length() > 700:
            release_notes = release_notes.substr(0, 700) + "…"
        var message := "Version actuelle : " + APP_VERSION + "\nNouvelle version : " + latest_version + "\n\n"
        message += release_notes if not release_notes.is_empty() else "Une nouvelle version de LIFE PATH est disponible."
        var apk_url := ""
        var assets: Array = release.get("assets", [])
        for asset in assets:
            if asset is Dictionary and str(asset.get("name", "")) == "LIFE-PATH.apk":
                apk_url = str(asset.get("browser_download_url", ""))
                break
        if apk_url.begins_with("https://github.com/"):
            _show_update_prompt(message, apk_url)
        elif show_dialog:
            _show_update_message("Mise à jour indisponible", "La nouvelle version existe, mais son fichier LIFE-PATH.apk est absent de la publication GitHub.")
    elif show_dialog:
        _show_update_message("LIFE PATH est à jour", "Tu utilises la version " + APP_VERSION + ". Aucune mise à jour n'est disponible.")


func _is_newer_version(latest: String, current: String) -> bool:
    var latest_parts := latest.split(".")
    var current_parts := current.split(".")
    for index in range(3):
        var latest_number := int(latest_parts[index]) if index < latest_parts.size() else 0
        var current_number := int(current_parts[index]) if index < current_parts.size() else 0
        if latest_number > current_number:
            return true
        if latest_number < current_number:
            return false
    return false


func _show_update_prompt(message: String, apk_url: String) -> void:
    var dialog := ConfirmationDialog.new()
    dialog.title = "MISE À JOUR DISPONIBLE"
    dialog.dialog_text = message + "\n\nAppuie sur Télécharger pour récupérer directement l'APK. Android te demandera ensuite de confirmer l'installation."
    dialog.ok_button_text = "Télécharger l'APK"
    dialog.cancel_button_text = "Plus tard"
    dialog.confirmed.connect(func(): OS.shell_open(apk_url))
    add_child(dialog)
    dialog.popup_centered(Vector2i(440, 420))


func _show_update_message(heading: String, message: String) -> void:
    var dialog := AcceptDialog.new()
    dialog.title = heading
    dialog.dialog_text = message
    add_child(dialog)
    dialog.confirmed.connect(dialog.queue_free)
    dialog.canceled.connect(dialog.queue_free)
    dialog.popup_centered(Vector2i(400, 220))
