extends Control

const SAVE_PATH := "user://life_path_save.json"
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
var social_account_created := false
var social_platform := "LifeNet"
var social_followers := 0
var social_posts: Array = []
var social_reputation := 50
var social_partnerships := 0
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
var family_events: Array = []
var world_countries: Array = []
var visited_countries: Array = ["France"]
var travel_history: Array = []
var current_city := "Laragne-Montéglin"
var city_development := 50
var city_housing_index := 100
var insurance_level := 0
# LIFE PATH 3.0 — progression personnelle persistante
var intelligence := 50
var discipline := 50
var creativity := 50
var charisma := 50
var fitness := 50
var stress := 20
var reputation := 50
var career_xp := 0
var life_skill_xp := 0
var life_skills: Dictionary = {"Communication": 0, "Cuisine": 0, "Sport": 0, "Créativité": 0, "Gestion": 0, "Informatique": 0, "Mécanique": 0, "Leadership": 0}
var life_goals: Array = []
var life_achievements: Array = []
var life_milestones: Array = []
var life_events_seen: Array = []
var life_path_version := 3
var social_contacts: Array = []
var children_profiles: Array = []
var family_relationships: Dictionary = {"Mère": 65, "Père": 60, "Fratrie": 55}
var social_events_count := 0
# Carrière V3 : performance, satisfaction, collègues et parcours professionnel.
var career_level := 1
var career_performance := 50
var career_satisfaction := 60
var boss_relationship := 50
var colleague_relationship := 50
var career_years := 0
var career_contract := "Sans emploi"
var career_history: Array = []
var career_applications := 0
var career_interview_score := 0
var career_job_offer: Dictionary = {}
var career_job_offer_expiry := 0
var career_retraining_field := ""
var career_retraining_progress := 0
var career_warning_count := 0
var career_unemployment_years := 0
var career_event_pending := ""
var career_event_year := 0
var tab := "Accueil"
var page: VBoxContainer
var event_choice_selected := -1
var year_report_pending := false
var year_report_text := ""
var _action_locked := false
var _update_request_active := false
var _update_download_active := false
var _downloaded_update_path := ""

# LIFE PATH 4.0 — système de vie approfondi
var mental_health := 75
var lifestyle_balance := 55
var debt_personal := 0
var credit_score := 650
var savings_goal := 0
var savings_goal_name := ""
var life_choices_count := 0
var random_life_event_cooldown := 0
var owned_vehicles: Array = []
var qualifications: Array = []
var life_legacy := 0
var life_event_pending: Dictionary = {}
var life_event_history: Array = []

func _evolve_deep_life_simulation() -> void:
    mental_health = clampi(mental_health + int(round((happiness - 55) * 0.08)) - int(stress / 28), 0, 100)
    lifestyle_balance = clampi(int(round((happiness + mental_health) / 2.0)), 0, 100)
    if mental_health < 25:
        stress = mini(100, stress + 7)
        _log("Ton moral est fragile. Tu devrais ralentir et prendre soin de toi.")
    elif mental_health > 80:
        stress = maxi(0, stress - 4)
        health = maxi(0, health - 3)
    if debt_personal > 0:
        var interest := maxi(0, int(round(debt_personal * 0.045)))
        debt_personal += interest
        if money > 0:
            var repayment := mini(money, mini(debt_personal, maxi(100, salary / 3)))
            money -= repayment
            debt_personal -= repayment
    if savings_goal > 0 and money >= savings_goal:
        life_legacy += 1
        _log("🏆 Objectif d'épargne atteint : " + savings_goal_name + ".")
        life_achievements.append("Objectif d'épargne : " + savings_goal_name)
        savings_goal = 0
        savings_goal_name = ""
    if random_life_event_cooldown > 0:
        random_life_event_cooldown -= 1
    elif age >= 16 and randi_range(1, 100) <= 48:
        _trigger_deep_life_event()
        random_life_event_cooldown = 1

func _trigger_deep_life_event() -> void:
    var events: Array = []
    if job != "Aucun":
        events.append({"title":"Une opportunité professionnelle","body":"Un ancien collègue te recommande pour un poste mieux payé. Tu peux tenter ta chance, mais le changement comporte un risque.","left":"Tenter ma chance","right":"Rester prudent","kind":"career"})
        events.append({"title":"Une période de surcharge","body":"Le travail devient plus intense. Accepter les heures supplémentaires rapporte de l'argent, mais augmente la fatigue.","left":"Accepter (+900 €)","right":"Préserver mon équilibre","kind":"workload"})
    events.append({"title":"Une dépense imprévue","body":"Une réparation ou une facture inattendue arrive dans ta vie. Comment réagis-tu ?","left":"Payer immédiatement (−450 €)","right":"Échelonner la dépense","kind":"expense"})
    events.append({"title":"Un nouveau départ","body":"Tu ressens le besoin de changer quelque chose dans ton quotidien. Prendre du temps pour toi peut améliorer ton moral.","left":"Faire une pause","right":"Garder mes habitudes","kind":"reset"})
    events.append({"title":"Une rencontre marquante","body":"Tu fais la connaissance d'une personne qui pourrait devenir un contact important.","left":"Créer un lien","right":"Rester discret","kind":"social"})
    var event: Dictionary = events[randi_range(0, events.size() - 1)]
    var dialog := ConfirmationDialog.new()
    dialog.title = "ÉVÉNEMENT DE VIE — " + str(event.title)
    dialog.dialog_text = str(event.body) + "\n\nChoisis une réaction. Ton choix aura des conséquences."
    dialog.ok_button_text = str(event.left)
    dialog.cancel_button_text = str(event.right)
    dialog.confirmed.connect(func(): _apply_deep_life_choice(str(event.kind), true))
    dialog.canceled.connect(func(): _apply_deep_life_choice(str(event.kind), false))
    add_child(dialog)
    dialog.popup_centered(_update_dialog_size(0.52))

func _apply_deep_life_choice(kind: String, positive: bool) -> void:
    life_choices_count += 1
    match kind:
        "career":
            if positive:
                career_performance = mini(100, career_performance + 10)
                career_xp += 20
                reputation = mini(100, reputation + 3)
                _log("Tu as saisi une opportunité professionnelle. Tes efforts renforcent ton profil.")
            else:
                stress = maxi(0, stress - 4)
                career_satisfaction = mini(100, career_satisfaction + 2)
                _log("Tu as préféré conserver ta stabilité professionnelle.")
        "workload":
            if positive:
                money += 900
                stress = mini(100, stress + 12)
                _log("Tu as accepté une surcharge de travail : +900 €, mais davantage de fatigue.")
            else:
                mental_health = mini(100, mental_health + 5)
                _log("Tu as refusé les heures supplémentaires pour préserver ton équilibre.")
        "expense":
            if positive:
                money = maxi(0, money - 450)
                _log("Tu as réglé immédiatement une dépense imprévue de 450 €.")
            else:
                debt_personal += 450
                _log("Tu as échelonné une dépense de 450 €. Elle rejoint tes dettes personnelles.")
        "reset":
            if positive:
                happiness = mini(100, happiness + 9)
                mental_health = mini(100, mental_health + 10)
                stress = maxi(0, stress - 12)
                _log("Tu as pris du recul et retrouvé un peu d'équilibre.")
            else:
                discipline = mini(100, discipline + 2)
                stress = mini(100, stress + 3)
                _log("Tu as gardé tes habitudes et poursuivi tes objectifs.")
        "social":
            if positive:
                charisma = mini(100, charisma + 2)
                social_need = mini(100, social_need + 10)
                reputation = mini(100, reputation + 2)
                _log("Tu as développé une nouvelle relation et élargi ton réseau.")
            else:
                social_need = maxi(0, social_need - 2)
                _log("Tu as choisi de ne pas donner suite à cette rencontre.")
    _save_game()
    _build_ui()

func _set_savings_goal(goal_name: String, amount: int) -> void:
    if amount <= 0:
        return
    savings_goal_name = goal_name
    savings_goal = amount
    _log("Nouvel objectif financier : " + goal_name + " (" + _money_text(amount) + " €).")
    _save_game()
    _build_ui()

func _pay_personal_debt(amount: int) -> void:
    var payment := mini(money, mini(debt_personal, amount))
    if payment <= 0:
        return
    money -= payment
    debt_personal -= payment
    credit_score = mini(850, credit_score + int(payment / 250))
    _log("Remboursement de dette : " + _money_text(payment) + " €. Dette restante : " + _money_text(debt_personal) + " €.")
    _save_game()
    _build_ui()

func _deep_life_page() -> void:
    _title("Équilibre de vie")
    _card("🧠 Santé mentale", str(mental_health) + "/100\n" + _stat_bar(mental_health))
    _card("⚖️ Équilibre personnel", str(lifestyle_balance) + "/100\n" + _stat_bar(lifestyle_balance))
    _card("💳 Situation de crédit", "Dette personnelle : " + _money_text(debt_personal) + " €\nIndice de crédit : " + str(credit_score) + "/850")
    if debt_personal > 0:
        _button("Rembourser 250 € de dette", _pay_personal_debt.bind(250), money >= 250)
        _button("Rembourser 1 000 € de dette", _pay_personal_debt.bind(1000), money >= 1)
    _title("OBJECTIF FINANCIER")
    if savings_goal > 0:
        _card("🎯 " + savings_goal_name, "Objectif : " + _money_text(savings_goal) + " €\nArgent disponible : " + _money_text(money) + " €")
    else:
        _label("Choisis un objectif pour donner un cap à ton épargne.")
        _button("Épargner pour un véhicule • 5 000 €", _set_savings_goal.bind("Mon véhicule", 5000))
        _button("Épargner pour un logement • 20 000 €", _set_savings_goal.bind("Mon logement", 20000))
        _button("Épargner pour un projet • 10 000 €", _set_savings_goal.bind("Mon projet", 10000))
    _title("BILAN PERSONNEL")
    _card("Décisions prises", str(life_choices_count) + " choix d'événements de vie\nRéussites financières : " + str(life_legacy))
    _button("Prendre du temps pour soi", func():
        happiness = mini(100, happiness + 8)
        mental_health = mini(100, mental_health + 7)
        stress = maxi(0, stress - 8)
        _log("Tu as pris du temps pour toi. Ton équilibre s'améliore.")
        _save_game()
        _build_ui()
    )


func _ready() -> void:
    _load_game()
    _ensure_world()
    _check_for_updates(false)
    if character_created:
        _build_ui()
    else:
        _build_creation_screen()


func _build_creation_screen() -> void:
    for child in get_children():
        child.queue_free()
    var bg := ColorRect.new()
    bg.color = Color("#101722")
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
    title.add_theme_color_override("font_color", Color("#72C7D0"))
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
    label.add_theme_color_override("font_color", Color("#72C7D0"))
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
    bg.color = Color("#101722")
    bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(bg)

    var root := VBoxContainer.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    root.add_theme_constant_override("separation", 0)
    root.add_theme_constant_override("margin_left", 12)
    root.add_theme_constant_override("margin_right", 12)
    root.add_theme_constant_override("margin_top", 10)
    root.add_theme_constant_override("margin_bottom", 8)
    add_child(root)

    var header := HBoxContainer.new()
    header.add_theme_constant_override("separation", 8)
    root.add_child(header)
    var brand := Label.new()
    brand.text = "LIFE PATH"
    brand.add_theme_font_size_override("font_size", 23)
    brand.add_theme_color_override("font_color", Color("#E8EEF6"))
    header.add_child(brand)
    var spacer := Control.new()
    spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    header.add_child(spacer)
    var date := Label.new()
    date.text = str(year) + "  •  " + str(age) + " ans"
    date.add_theme_font_size_override("font_size", 14)
    date.add_theme_color_override("font_color", Color("#9AABC0"))
    header.add_child(date)
    var update_button := Button.new()
    update_button.text = "⋮"
    update_button.tooltip_text = "Mises à jour et téléchargements"
    update_button.custom_minimum_size = Vector2(48, 44)
    update_button.add_theme_font_size_override("font_size", 22)
    update_button.pressed.connect(_open_update_menu)
    header.add_child(update_button)

    var divider := HSeparator.new()
    divider.add_theme_color_override("color", Color("#344458"))
    root.add_child(divider)

    var scroll := ScrollContainer.new()
    scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
    scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
    root.add_child(scroll)
    page = VBoxContainer.new()
    page.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    page.add_theme_constant_override("separation", 12)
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
        "Famille": _family_page()
        "Journal": _journal_page()
        "Profil": _profile_page()
        "Compétences": _skills_page()
        "Objectifs": _goals_page()
        "Équilibre": _deep_life_page()
        "Réseaux": _social_page()
        _: _home_page()

    var nav_panel := PanelContainer.new()
    var nav_style := StyleBoxFlat.new()
    nav_style.bg_color = Color("#1B2635")
    nav_style.border_color = Color("#344458")
    nav_style.border_width_top = 1
    nav_style.content_margin_left = 4
    nav_style.content_margin_right = 4
    nav_style.content_margin_top = 6
    nav_style.content_margin_bottom = 4
    nav_panel.add_theme_stylebox_override("panel", nav_style)
    root.add_child(nav_panel)

    var nav := GridContainer.new()
    nav.columns = 5
    nav.add_theme_constant_override("h_separation", 3)
    nav_panel.add_child(nav)
    var groups := [
        {"label":"⌂\nAccueil","tab":"Accueil"},
        {"label":"♡\nVie","tab":"Activités"},
        {"label":"⚒\nTravail","tab":"Carrière"},
        {"label":"⌂\nMaison","tab":"Patrimoine"},
        {"label":"▤\nMenu","tab":"Journal"}
    ]
    for item in groups:
        var b := Button.new()
        b.text = str(item.label)
        b.custom_minimum_size = Vector2(0, 62)
        b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        b.add_theme_font_size_override("font_size", 13)
        var selected := tab == str(item.tab) or (str(item.tab) == "Activités" and tab in ["Études", "Relations"]) or (str(item.tab) == "Carrière" and tab == "Finances") or (str(item.tab) == "Patrimoine" and tab == "Monde")
        var icon_color := Color("#E56B75") if str(item.tab) == "Activités" else (Color("#79B8D2") if str(item.tab) == "Carrière" else (Color("#D4B477") if str(item.tab) == "Patrimoine" else (Color("#A99AD8") if str(item.tab) == "Journal" else Color("#9FB8C8"))))
        b.add_theme_color_override("font_color", icon_color if selected else Color("#9AABC0"))
        b.add_theme_color_override("font_hover_color", icon_color)
        var normal := StyleBoxFlat.new()
        normal.bg_color = Color("#1B2635")
        normal.border_color = Color("#344458")
        normal.set_border_width_all(1)
        if selected:
            normal.bg_color = Color("#202D3D")
            normal.border_color = Color("#557B89")
        normal.set_corner_radius_all(10)
        b.add_theme_stylebox_override("normal", normal)
        var hover := normal.duplicate() as StyleBoxFlat
        hover.bg_color = Color("#29394D")
        hover.border_color = Color("#607F8C")
        b.add_theme_stylebox_override("hover", hover)
        b.add_theme_stylebox_override("pressed", hover)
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
    elif not life_event_pending.is_empty():
        var modal_layer := CanvasLayer.new()
        modal_layer.layer = 10
        add_child(modal_layer)
        _show_life_event_modal(modal_layer)

func _go_to_group(destination: String) -> void:
    _go_to(destination)

func _show_modal_panel(root: CanvasLayer, heading: String, description: String) -> VBoxContainer:
    var shade := ColorRect.new()
    shade.color = Color(0.18, 0.22, 0.29, 0.48)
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
    style.bg_color = Color("#1B2635")
    style.set_corner_radius_all(18)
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
    title_label.add_theme_color_override("font_color", Color("#72C7D0"))
    box.add_child(title_label)
    var body_label := Label.new()
    body_label.text = description
    body_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    body_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    body_label.add_theme_font_size_override("font_size", 16)
    box.add_child(body_label)
    return box

func _show_world_event_modal(root: CanvasLayer) -> void:
    var box := _show_modal_panel(root, "ÉVÉNEMENT • " + str(active_world_event.get("title", "Décision")), str(active_world_event.get("description", "")) + "\\n\\nChoisis une réponse, puis valide en bas.")
    var first := Button.new()
    first.text = str(active_world_event.get("a", "Choix 1"))
    first.custom_minimum_size.y = 50
    first.add_theme_font_size_override("font_size", 15)
    first.modulate = Color("#72C7D0") if event_choice_selected == 0 else Color.WHITE
    first.pressed.connect(func():
        event_choice_selected = 0
        _build_ui()
    )
    box.add_child(first)
    var second := Button.new()
    second.text = str(active_world_event.get("b", "Choix 2"))
    second.custom_minimum_size.y = 50
    second.add_theme_font_size_override("font_size", 15)
    second.modulate = Color("#72C7D0") if event_choice_selected == 1 else Color.WHITE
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
    var box := _show_modal_panel(root, "BILAN DE TON ANNÉE", year_report_text + "\\n\\nPrends connaissance de ce bilan avant de continuer.")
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

func _generate_life_event() -> void:
    if not life_event_pending.is_empty() or randi_range(1, 100) > 72:
        return
    var choices: Array = []
    var title := ""
    var body := ""
    if age < 6:
        title = "Tes premiers pas vers l'autonomie"
        body = "Tu commences à découvrir le monde qui t'entoure. Ta famille t'encourage à essayer de nouvelles choses."
        choices = [{"text":"Découvrir une nouvelle activité","result":"Tu gagnes en curiosité et en confiance.","effects":{"intelligence":2,"happiness":4,"charisma":1}},{"text":"Passer du temps avec ta famille","result":"Les liens familiaux se renforcent.","effects":{"relationship":4,"mental_health":3}},{"text":"Essayer seul et à ton rythme","result":"Tu apprends à faire confiance à tes capacités.","effects":{"discipline":2,"happiness":2}}]
    elif age < 12:
        title = "Une amitié à l'école"
        body = "Un nouvel élève arrive dans ta classe et semble un peu perdu. Comment réagis-tu ?"
        choices = [{"text":"L'inviter à jouer","result":"Une amitié pourrait commencer.","effects":{"charisma":3,"relationship":5,"happiness":4}},{"text":"L'aider à découvrir l'école","result":"Tu gagnes sa confiance.","effects":{"reputation":3,"discipline":2}},{"text":"Rester avec ton groupe","result":"Tu gardes tes habitudes.","effects":{"happiness":1}}]
    elif age < 18:
        title = "La pression du groupe"
        body = "Tes amis veulent que tu fasses quelque chose qui ne te ressemble pas."
        choices = [{"text":"Dire non et assumer","result":"Tu affirmes ta personnalité.","effects":{"discipline":4,"reputation":3,"stress":-2}},{"text":"Suivre pour être accepté","result":"Tu te rapproches du groupe.","effects":{"relationship":3,"happiness":2,"stress":4}},{"text":"Proposer une autre idée","result":"Tu trouves un compromis.","effects":{"charisma":4,"relationship":2}}]
    elif age < 26:
        title = "Une rencontre inattendue"
        body = "Lors d'une sortie, tu rencontres quelqu'un avec qui le courant passe."
        choices = [{"text":"Proposer de se revoir","result":"Une nouvelle relation commence peut-être.","effects":{"charisma":4,"relationship":5,"happiness":4}},{"text":"Prendre le temps de discuter","result":"Vous apprenez à vous connaître.","effects":{"charisma":3,"mental_health":2}},{"text":"Rester concentré sur tes projets","result":"Tu privilégies tes objectifs.","effects":{"discipline":3}}]
    elif age < 60:
        title = "Un tournant professionnel"
        body = "Ton quotidien commence à te peser. Une possibilité de changement se présente."
        choices = [{"text":"Tenter une reconversion","result":"Tu investis dans ton avenir.","effects":{"money":-700,"education":1,"intelligence":3,"stress":5}},{"text":"Négocier de meilleures conditions","result":"Tu défends tes intérêts.","effects":{"money":500,"reputation":2,"charisma":2}},{"text":"Garder ta stabilité","result":"Tu privilégies la sécurité.","effects":{"mental_health":4,"stress":-4}}]
    else:
        title = "Un nouveau chapitre"
        body = "Tu as davantage de temps pour toi. Une activité pourrait donner un nouvel élan à tes journées."
        choices = [{"text":"Rejoindre une association","result":"Tu rencontres de nouvelles personnes.","effects":{"relationship":5,"happiness":4,"health":2}},{"text":"Transmettre ton expérience","result":"Ton savoir-faire aide les plus jeunes.","effects":{"reputation":5,"charisma":3}},{"text":"Profiter du calme","result":"Tu retrouves de la sérénité.","effects":{"mental_health":5,"stress":-5}}]
    life_event_pending = {"title":title,"body":body,"choices":choices}

func _resolve_life_event(choice_index: int) -> void:
    if life_event_pending.is_empty():
        return
    var choices: Array = life_event_pending.get("choices", [])
    if choice_index < 0 or choice_index >= choices.size():
        return
    var choice: Dictionary = choices[choice_index]
    var effects: Dictionary = choice.get("effects", {})
    money += int(effects.get("money", 0))
    health = clampi(health + int(effects.get("health", 0)), 0, 100)
    happiness = clampi(happiness + int(effects.get("happiness", 0)), 0, 100)
    intelligence = clampi(intelligence + int(effects.get("intelligence", 0)), 0, 100)
    discipline = clampi(discipline + int(effects.get("discipline", 0)), 0, 100)
    charisma = clampi(charisma + int(effects.get("charisma", 0)), 0, 100)
    reputation = clampi(reputation + int(effects.get("reputation", 0)), 0, 100)
    relationship = clampi(relationship + int(effects.get("relationship", 0)), 0, 100)
    stress = clampi(stress + int(effects.get("stress", 0)), 0, 100)
    mental_health = clampi(mental_health + int(effects.get("mental_health", 0)), 0, 100)
    education += int(effects.get("education", 0))
    life_choices_count += 1
    life_event_history.append({"year":year,"age":age,"title":str(life_event_pending.get("title", "Événement")),"choice":str(choice.get("text", "")),"result":str(choice.get("result", ""))})
    if life_event_history.size() > 100:
        life_event_history.pop_front()
    _log(str(life_event_pending.get("title", "Événement")) + " — " + str(choice.get("text", "")) + ". " + str(choice.get("result", "")))
    life_event_pending = {}
    _save_game()
    _build_ui()

func _show_life_event_modal(root: CanvasLayer) -> void:
    var box := _show_modal_panel(root, "UN MOMENT DE TA VIE • " + str(life_event_pending.get("title", "Événement")), str(life_event_pending.get("body", "")) + "\n\nQue décides-tu ?")
    var choices: Array = life_event_pending.get("choices", [])
    for index in range(choices.size()):
        var choice: Dictionary = choices[index]
        var button := Button.new()
        button.text = str(choice.get("text", "Continuer"))
        button.custom_minimum_size.y = 54
        button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        button.pressed.connect(_resolve_life_event.bind(index))
        box.add_child(button)
func _go_to(destination: String) -> void:
    tab = destination
    _build_ui()

func _title(value: String) -> void:
    var l := Label.new()
    l.text = value
    l.add_theme_font_size_override("font_size", 21)
    l.add_theme_color_override("font_color", Color("#72C7D0"))
    page.add_child(l)

func _label(value: String, size: int = 15, color: String = "#B8C6D8") -> void:
    var l := Label.new()
    l.text = value
    l.add_theme_font_size_override("font_size", size)
    l.add_theme_color_override("font_color", Color(color))
    l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    page.add_child(l)

func _card(heading: String, body: String) -> void:
    var panel := PanelContainer.new()
    var style := StyleBoxFlat.new()
    style.bg_color = Color("#1B2635")
    style.set_corner_radius_all(14)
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
    h.add_theme_color_override("font_color", Color("#72C7D0"))
    h.add_theme_font_size_override("font_size", 15)
    box.add_child(h)
    var body_label := Label.new()
    body_label.text = body
    body_label.add_theme_color_override("font_color", Color("#E1E9F2"))
    body_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    box.add_child(body_label)

func _button(caption: String, action: Callable, enabled: bool = true) -> void:
    var b := Button.new()
    b.text = caption
    b.disabled = not enabled
    b.custom_minimum_size = Vector2(0, 54)
    b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    b.add_theme_font_size_override("font_size", 15)
    b.add_theme_color_override("font_color", Color("#E1E9F2"))
    b.add_theme_color_override("font_hover_color", Color("#ffffff"))
    b.add_theme_color_override("font_pressed_color", Color("#DCE5EF"))
    var normal := StyleBoxFlat.new()
    normal.bg_color = Color("#202D3D")
    normal.border_color = Color("#344458")
    normal.set_border_width_all(1)
    normal.set_corner_radius_all(12)
    normal.content_margin_left = 12
    normal.content_margin_right = 12
    normal.content_margin_top = 9
    normal.content_margin_bottom = 9
    var hover := normal.duplicate() as StyleBoxFlat
    hover.bg_color = Color("#29394D")
    hover.border_color = Color("#52677F")
    var pressed := normal.duplicate() as StyleBoxFlat
    pressed.bg_color = Color("#34485F")
    var disabled_style := normal.duplicate() as StyleBoxFlat
    disabled_style.bg_color = Color("#101722")
    disabled_style.border_color = Color("#3B5068")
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

func _stat_bar(value: int) -> String:
    var filled := int(round(clampf(float(value), 0.0, 100.0) / 10.0))
    return "●".repeat(filled) + "○".repeat(10 - filled)

func _home_page() -> void:
    _title("Ma vie")
    _label("Chaque année écrit un nouveau chapitre.", 14, "#9AABC0")

    var profile := PanelContainer.new()
    var profile_style := StyleBoxFlat.new()
    profile_style.bg_color = Color("#1B2635")
    profile_style.set_corner_radius_all(16)
    profile_style.content_margin_left = 16
    profile_style.content_margin_right = 16
    profile_style.content_margin_top = 14
    profile_style.content_margin_bottom = 14
    profile.add_theme_stylebox_override("panel", profile_style)
    page.add_child(profile)
    var profile_box := VBoxContainer.new()
    profile_box.add_theme_constant_override("separation", 5)
    profile.add_child(profile_box)
    var name_label := Label.new()
    name_label.text = "👤  " + character_name
    name_label.add_theme_font_size_override("font_size", 22)
    name_label.add_theme_color_override("font_color", Color("#E8EEF6"))
    profile_box.add_child(name_label)
    var details := Label.new()
    details.text = "%s  •  %s  •  %s" % [str(age) + " ans", birthplace, job]
    details.add_theme_font_size_override("font_size", 14)
    details.add_theme_color_override("font_color", Color("#9AABC0"))
    details.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    profile_box.add_child(details)

    _title("MES STATISTIQUES")
    _card("❤️ Santé  " + str(health) + "/100", _stat_bar(health))
    _card("😊 Bonheur  " + str(happiness) + "/100", _stat_bar(happiness))
    _card("🤝 Relations  " + str(relationship) + "/100", _stat_bar(relationship))

    _title("SITUATION PERSONNELLE")
    _card("💶 Argent", _money_text(money) + " €\nRevenu mensuel : " + _money_text(salary) + " €")
    _card("🏠 Logement", housing + "\nDépenses mensuelles : " + _money_text(monthly_cost) + " €")
    _card("👨‍👩‍👧 Famille", partner + ((" • " + partner_name) if partner_name != "" else "") + "\nEnfants : " + str(children) + "  •  Amis : " + str(friends))

    var year_button := Button.new()
    year_button.text = "▶  VIVRE UNE ANNÉE DE PLUS"
    year_button.custom_minimum_size.y = 62
    year_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    year_button.add_theme_font_size_override("font_size", 17)
    var year_style := StyleBoxFlat.new()
    year_style.bg_color = Color("#526D82")
    year_style.set_corner_radius_all(14)
    year_button.add_theme_stylebox_override("normal", year_style)
    var year_hover := year_style.duplicate() as StyleBoxFlat
    year_hover.bg_color = Color("#607F96")
    year_button.add_theme_stylebox_override("hover", year_hover)
    year_button.add_theme_color_override("font_color", Color("#1B2635"))
    year_button.pressed.connect(_run_action_once.bind(_live_year))
    page.add_child(year_button)

    _title("🌍 LE MONDE AUTOUR DE TOI")
    _card("Actualités • " + str(year), latest_world_news)
    _title("DÉVELOPPEMENT PERSONNEL")
    _card("Progression", "Réputation : %d/100 • Stress : %d/100\\nIntelligence : %d • Discipline : %d • Charisme : %d" % [reputation, stress, intelligence, discipline, charisma])
    _button("Mon profil et ma personnalité", func(): _go_to("Profil"))
    _button("Compétences et apprentissages", func(): _go_to("Compétences"))
    _button("Objectifs et réussites", func(): _go_to("Objectifs"))
    _button("Famille et générations", func(): _go_to("Famille"))
    _button("Monde et pays", func(): _go_to("Monde"))
    _button("Équilibre, santé mentale et objectifs financiers", func(): _go_to("Équilibre"))
    _button("Personnaliser mon personnage", _customize_character)
    _button("Changer mon prénom", _change_name)

func _activities_page() -> void:
    _title("Activités et quotidien")
    _label("Tes choix influencent ta vie, tes relations et ton état général.")
    _card("TON QUOTIDIEN", "Satiété : %d/100\nHygiène : %d/100\nBesoin de contacts : %d/100" % [nutrition, hygiene, social_need])
    _button("🥪 Préparer un repas • 8 €", _daily_meal, money >= 8)
    _button("🚿 Se laver et prendre soin de soi • gratuit", _daily_hygiene)
    _button("💬 Passer du temps avec ses proches • gratuit", _daily_social)
    _button("🛌 Faire une vraie nuit de repos", _daily_sleep)
    _button("🏃 Faire du sport", func(): _activity("Sport", 5, 5))
    _button("📚 Lire et apprendre", _read_book)
    _button("🎮 Prendre un moment de détente", func(): _activity("Moment de détente", 0, 12))
    _button("🍽️ Aller au restaurant  • 35 €", func(): _spend_activity("Restaurant", 35, 10))
    _button("🌳 Sortir au parc  • gratuit", func(): _activity("Sortie au parc", 0, 8))
    _button("🧑‍🤝‍🧑 Voir des amis  • 20 €", _see_friends)
    _button("🏥 Prendre soin de sa santé  • 45 €", _healthcare)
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

func _study_page() -> void:
    _title("École et formation")
    var stage := "Petite enfance"
    if age >= 3 and age < 6: stage = "Maternelle"
    elif age >= 6 and age < 11: stage = "École primaire"
    elif age >= 11 and age < 15: stage = "Collège"
    elif age >= 15 and age < 18: stage = "Lycée"
    elif age >= 18 and education < 2: stage = "Études supérieures possibles"
    elif education >= 2: stage = "Formation qualifiante acquise"
    _card("PARCOURS SCOLAIRE", "Âge : %d ans\nÉtape : %s\nNiveau de qualification : %d" % [age, stage, education])
    _button("Étudier sérieusement", _study)
    _button("Suivre une formation professionnelle  • 450 €", _training, age >= 16)
    _button("Passer un diplôme supérieur  • 900 €", _higher_education, age >= 18)
    _button("Prendre une année de pause", func(): _activity("Année de pause", 0, 4))

func _career_page() -> void:
    _title("Travail, métiers et entreprises")
    _card("MA SITUATION", "Métier : %s\\nSalaire net mensuel : %d €\\nEntreprise personnelle : %s\\nBénéfice mensuel estimé : %d €" % [job, salary, business if business != "" else "Aucune", business_monthly_profit])
    _title("PARCOURS PROFESSIONNEL")
    _card("TON ÉVOLUTION", "Niveau : %d\\nPerformance : %d/100\\nSatisfaction : %d/100\\nRelation avec le responsable : %d/100\\nAmbiance avec les collègues : %d/100\\nAncienneté : %d an(s)\\nContrat : %s" % [career_level, career_performance, career_satisfaction, boss_relationship, colleague_relationship, career_years, career_contract])
    if job != "Aucun":
        _button("Préparer une promotion • travailler ses compétences", _career_train)
        _button("Demander une augmentation", _career_negotiate)
        _button("Améliorer les relations avec les collègues", _career_teamwork)
        _button("Discuter avec le responsable", _career_boss_meeting)
        _button("Chercher une évolution dans l'entreprise", _career_seek_promotion)
    _title("RECHERCHE D'EMPLOI ET ENTRETIENS")
    if job == "Aucun":
        _card("Situation actuelle", "Années sans emploi : %d\\nCandidatures envoyées : %d" % [career_unemployment_years, career_applications])
        _button("Consulter les offres et passer un entretien", _career_open_interview, age >= 16)
        if not career_job_offer.is_empty():
            _card("PROPOSITION D'EMBAUCHE", "%s\\nSalaire proposé : %d €/mois\\nEntretien : %d/100" % [str(career_job_offer.get("name", "")), int(career_job_offer.get("salary", 0)), career_interview_score])
            _button("Accepter cette offre", _career_accept_offer)
            _button("Refuser cette offre", _career_decline_offer)
    else:
        _button("Préparer une reconversion professionnelle", _career_start_retraining)
        if career_retraining_field != "":
            _card("RECONVERSION EN COURS", "Secteur visé : %s\\nProgression : %d/3" % [career_retraining_field, career_retraining_progress])
            _button("Suivre une étape de formation • 250 €", _career_retraining_step, money >= 250)
    if job != "Aucun" and career_event_pending != "":
        _card("ÉVÉNEMENT AU TRAVAIL", _career_event_description())
        _button("M'impliquer et faire mes preuves", _career_event_positive)
        _button("Privilégier la prudence", _career_event_safe)
    _title("HISTORIQUE PROFESSIONNEL")
    if career_history.is_empty():
        _label("Ton parcours professionnel apparaîtra ici.")
    else:
        for entry in career_history:
            _card(str(entry.get("year", year)) + " • " + str(entry.get("title", "Événement")), str(entry.get("detail", "")))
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
        _card("TON ENTREPRISE", business + "\\nBénéfice mensuel estimé : " + str(business_monthly_profit) + " €")
        _card("ÉQUIPE ET DÉVELOPPEMENT", "Niveau : %d\\nEmployés : %d\\nAssociés : %d\\nDette professionnelle : %s €" % [business_level, business_employees, business_associates, _money_text(business_debt)])
        _button("Investir 1 000 € pour développer", _grow_business, money >= 1000)
        _button("Recruter un salarié • 500 €", _hire_employee, money >= 500 and business_employees < 30)
        _button("Faire entrer un associé • 2 000 €", _add_associate, money >= 2000 and business_associates < 3)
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
        _button(str(venture.name) + "\\n" + description, _create_venture.bind(venture), can_create)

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

func _business_monthly_net_estimate() -> int:
    if business == "":
        return 0
    var gross := int(round(float(business_monthly_profit) * float(world_economy) / 100.0))
    var payroll := business_employees * 1650
    var associate_share := int(round(max(0, gross - payroll) * business_associates * 0.10))
    return gross - payroll - associate_share - int(business_debt * 0.01)


func _finance_page() -> void:
    _title("Banque et budget")
    var monthly_business_net := _business_monthly_net_estimate()
    var annual_salary_income := salary * 12
    var annual_business_estimate := monthly_business_net * 12
    var annual_housing_cost := int(round(monthly_cost * 12 * (1.0 + world_inflation / 100.0)))
    var annual_forecast := annual_salary_income + annual_business_estimate - annual_housing_cost
    _card("COMPTE BANCAIRE", "%s € disponibles\\nSalaire mensuel net : %s €\\nRésultat mensuel estimé de l'entreprise : %s €\\nCharges logement mensuelles : %s €" % [_money_text(money), _money_text(salary), _money_text(monthly_business_net), _money_text(monthly_cost)])
    _card("PRÉVISION SUR UNE ANNÉE", "Salaire annuel : +%s €\\nEntreprise (après salaires et associés) : %s €\\nCharges logement annuelles : -%s €\\nRésultat prévisionnel : %s €" % [_money_text(annual_salary_income), _money_text(annual_business_estimate), _money_text(annual_housing_cost), _money_text(annual_forecast)])
    _label("Prévision indicative : le résultat réel de l'entreprise varie selon l'économie et les événements. Salaires, loyers et charges récurrentes sont comptabilisés au passage d'une année. Ne paie pas les charges une seconde fois ici.")
    _button("Épargner 100 €", _save_100, money >= 100)
    _button("Épargner 500 €", _save_500, money >= 500)
    _button("Faire un petit achat  • 80 €", func(): _purchase("Achat personnel", 80), money >= 80)
    _button("Demander une aide financière à un proche", _ask_family_money, age >= 16)

func _relations_page() -> void:
    _title("Famille, amis et amour")
    _card("ENTOURAGE", "Situation : %s\\nPartenaire : %s\\nAffection : %d/100\\nAmis proches : %d\\nEnfants : %d" % [partner, partner_name if partner_name != "" else "Personne", partner_affection, friends, children])
    _button("Faire une nouvelle rencontre", _meet_someone, age >= 16 and partner == "Célibataire")
    _button("Sortie romantique", _date_partner, partner != "Célibataire")
    _button("Offrir un cadeau • 40 €", _gift_partner, partner != "Célibataire" and money >= 40)
    _button("Parler d'engagement / mariage", _commit_partner, partner != "Célibataire" and partner_affection >= 55)
    _button("Se réconcilier", _reconcile_partner, partner != "Célibataire" and partner_affection < 45)
    _button("Avoir un enfant", _have_child, age >= 20 and partner != "Célibataire" and children < 5)
    _title("MES ENFANTS ET LEUR ÉVOLUTION")
    if children_profiles.is_empty():
        _label("Tes enfants auront chacun leur personnalité, leur parcours scolaire et une relation qui évolue avec tes choix.")
    for child_index in range(children_profiles.size()):
        var child: Dictionary = children_profiles[child_index]
        _card(str(child.get("name", "Enfant")) + " • " + str(child.get("age", 0)) + " ans", "Affection : %d/100 • Confiance : %d/100\\nÉcole : %s • Talent : %s" % [int(child.get("affection", 60)), int(child.get("trust", 60)), str(child.get("school", "Petite enfance")), str(child.get("talent", "À découvrir"))])
        _button("Discuter avec " + str(child.get("name", "mon enfant")), _parent_child_action.bind(child_index, "talk"))
        _button("Partager une activité avec " + str(child.get("name", "mon enfant")) + " • 20 €", _parent_child_action.bind(child_index, "activity"), money >= 20)
        _button("Aider " + str(child.get("name", "mon enfant")) + " dans ses études", _parent_child_action.bind(child_index, "study"), int(child.get("age", 0)) >= 6)
    _button("Appeler ma famille", func(): _relationship_action("Appel à la famille", 5))
    _button("Aider un proche • 50 €", _help_relative, money >= 50)
    _button("Se faire de nouveaux amis", _make_friend, age >= 5)
    _button("Sortie entre amis • 60 €", _friends_outing, friends > 0 and money >= 60)
    _title("MON CERCLE SOCIAL")
    _card("Relations individuelles", "Chaque personne a sa propre affection, sa confiance et son histoire. Les liens évoluent avec tes choix et le temps.")
    for i in range(social_contacts.size()):
        var contact: Dictionary = social_contacts[i]
        _card(str(contact.get("name", "Inconnu")) + " • " + str(contact.get("role", "Connaissance")), "Affection : %d/100\\nConfiance : %d/100\\nStatut : %s" % [int(contact.get("affection", 50)), int(contact.get("trust", 50)), str(contact.get("status", "Relation entretenue"))])
        _button("Prendre des nouvelles de " + str(contact.get("name", "ce proche")), _social_contact_action.bind(i, "call"))
        _button("Partager une activité avec " + str(contact.get("name", "ce proche")), _social_contact_action.bind(i, "activity"), money >= 20)
        _button("Présenter des excuses à " + str(contact.get("name", "ce proche")), _social_contact_action.bind(i, "apology"))
    _title("FAMILLE")
    for role in family_relationships.keys():
        _card(str(role), "Qualité du lien : %d/100" % int(family_relationships[role]))
        _button("Entretenir le lien avec " + str(role), _family_contact_action.bind(str(role)))
    _button("Ajouter un ami", _make_friend, age >= 5)
    _title("PARCOURS CRIMINEL — UNIVERS FICTIF")
    _card("TON STATUT", "Rang : %s\\nRespect : %d/100\\nInfluence : %d/100\\nÉquipe : %d\\nPression policière : %d/100" % [mafia_rank, mafia_respect, mafia_influence, mafia_crew, mafia_heat])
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
    _card("MON LOGEMENT", housing + "\\nCharges mensuelles : " + str(monthly_cost) + " €")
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
        _button(building_label + "\\nAcheter l'immeuble", _buy_building.bind(building), real_estate_agency and money >= int(building.price) and age >= 18)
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
        style.bg_color = Color("#1B2635")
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
        heading.add_theme_color_override("font_color", Color("#72C7D0"))
        card_box.add_child(heading)
        _property_card_label(card_box, str(property.rooms))
        _property_card_label(card_box, str(property.description))
        var price_label := Label.new()
        price_label.text = "Achat : " + _money_text(int(property.price)) + " € • Location : " + _money_text(int(property.rent)) + " €/mois"
        price_label.add_theme_color_override("font_color", Color("#21834A"))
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
    label.add_theme_color_override("font_color", Color("#B8C6D8"))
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

func _social_page() -> void:
    _title("Réseaux sociaux")
    if not social_account_created:
        _card("Créer ta présence en ligne", "Choisis ton univers, publie du contenu et construis une communauté. Ta réputation et tes publications influenceront ta progression.")
        _button("Créer un compte LifeNet", func():
            social_account_created = true
            social_platform = "LifeNet"
            _log("Tu viens d'ouvrir ton compte LifeNet. À toi de trouver ton public.")
            _save_game()
            _build_ui()
        )
        _button("Créer un compte Picsta", func():
            social_account_created = true
            social_platform = "Picsta"
            _log("Ton compte Picsta est créé. Tes photos et tes projets peuvent maintenant être découverts.")
            _save_game()
            _build_ui()
        )
        _button("Créer une chaîne vidéo", func():
            social_account_created = true
            social_platform = "VidéoPlus"
            _log("Tu as lancé ta chaîne vidéo. Il faudra publier régulièrement pour trouver ton audience.")
            _save_game()
            _build_ui()
        )
        return
    _card("@" + character_name.to_lower() + " • " + social_platform, _money_text(social_followers) + " abonnés\nRéputation en ligne : " + str(social_reputation) + "/100\nPartenariats : " + str(social_partnerships))
    _title("Créer du contenu")
    _button("Publier une tranche de vie", _social_post.bind("quotidien"))
    _button("Partager une passion ou un loisir", _social_post.bind("passion"))
    _button("Publier un projet professionnel", _social_post.bind("professionnel"))
    _button("Faire une vidéo tendance", _social_post.bind("tendance"))
    _title("Opportunités")
    _button("Étudier une proposition de partenariat", _social_partnership, social_followers >= 500)
    _button("Faire une pause des réseaux", _social_break)
    _title("Dernières publications")
    if social_posts.is_empty():
        _label("Tu n'as encore rien publié.")
    else:
        for post in social_posts.slice(maxi(0, social_posts.size() - 5)):
            _card(str(post.get("title", "Publication")), str(post.get("story", "")))

func _social_post(kind: String) -> void:
    if not social_account_created:
        return
    var reach := randi_range(20, 180) + int(charisma * 1.5) + int(reputation * 0.4)
    var story := ""
    var title := ""
    match kind:
        "quotidien":
            title = "Un moment de vie"
            story = "Tu as partagé un instant de ton quotidien. Quelques personnes s'y reconnaissent et lancent la conversation."
            reach += 30
        "passion":
            title = "Une passion partagée"
            story = "Ta publication attire des personnes qui partagent tes centres d'intérêt."
            reach += int(creativity * 1.2)
        "professionnel":
            title = "Un projet professionnel"
            story = "Ton travail est remarqué par plusieurs personnes du secteur. Une nouvelle occasion pourrait se présenter."
            reach += int(discipline * 1.4)
        _:
            title = "Une vidéo tendance"
            story = "La vidéo circule davantage que prévu. Les réactions sont nombreuses, mais certains commentaires sont critiques."
            reach += randi_range(80, 450)
            social_reputation = clampi(social_reputation + randi_range(-3, 4), 0, 100)
    var gained := maxi(1, int(reach * randf_range(0.35, 1.15)))
    social_followers += gained
    social_posts.append({"title": title, "story": story + " +" + str(gained) + " nouveaux abonnés."})
    if social_posts.size() > 20:
        social_posts.pop_front()
    _log(story + " Ton compte gagne en visibilité.")
    _save_game()
    _build_ui()

func _social_partnership() -> void:
    if social_followers < 500:
        return
    var offer := randi_range(120, 650) + int(social_followers / 25)
    if reputation < 25:
        _log("Une marque hésite à travailler avec toi à cause de ta réputation.")
    else:
        money += offer
        social_partnerships += 1
        _log("Une marque te propose une collaboration rémunérée. Tu acceptes et touches " + _money_text(offer) + " €.")
    _save_game()
    _build_ui()

func _social_break() -> void:
    social_reputation = mini(100, social_reputation + 2)
    _log("Tu prends tes distances avec les réseaux. Tu te concentres sur ta vie personnelle.")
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
    _title("TES DÉCISIONS MARQUANTES")
    if life_event_history.is_empty():
        _label("Tes choix personnels et leurs conséquences apparaîtront ici.")
    for event in life_event_history:
        _card(str(event.get("year", year)) + " • " + str(event.get("age", age)) + " ans — " + str(event.get("title", "Événement")), "Ton choix : " + str(event.get("choice", "")) + "\n" + str(event.get("result", "")))


func _family_page() -> void:
    _title("Famille et générations")
    _label("Les proches vieillissent avec toi. Tes choix influencent les liens familiaux.")
    _card("TON FOYER", "Statut : " + partner + ((" • " + partner_name) if partner_name != "" else "") + "\\nEnfants : " + str(children) + " • Membres suivis : " + str(family_tree.size()))
    if age < 16:
        _label("En grandissant, tu débloqueras les relations amoureuses, le couple et la parentalité.")
    elif age < 18:
        _label("Adolescence : les liens familiaux et les relations évoluent. La vie de couple sera disponible à l'âge adulte.")
    else:
        _label("Vie adulte : construire un foyer, entretenir les liens et accompagner les générations.")
    _title("ENFANTS")
    if children_profiles.is_empty():
        _label("Tu n'as pas encore d'enfant dans cette partie.")
    for i in range(children_profiles.size()):
        var child: Dictionary = children_profiles[i]
        _card(str(child.get("name", "Enfant")) + " • " + str(child.get("age", 0)) + " ans", "École : " + str(child.get("school", "À définir")) + "\\nAffection : " + str(child.get("affection", 60)) + "/100 • Confiance : " + str(child.get("trust", 60)) + "/100")
        _button("Passer du temps avec " + str(child.get("name", "mon enfant")), _family_child_activity.bind(i, "time"), age >= 16)
        _button("Encourager " + str(child.get("name", "mon enfant")), _family_child_activity.bind(i, "encourage"), age >= 16)
    _title("ARBRE FAMILIAL")
    for member in family_tree:
        _card(str(member.get("name", "Membre")) + " • " + str(member.get("role", "Famille")), str(member.get("age", 0)) + " ans" + (" • décédé" if not bool(member.get("alive", true)) else "") + "\\nLien : " + str(member.get("bond", 60)) + "/100")
    _title("ÉVÉNEMENTS FAMILIAUX")
    if family_events.is_empty():
        _label("Les grands moments de ta famille apparaîtront ici.")
    for event in family_events:
        _card(str(event.get("year", year)) + " • " + str(event.get("title", "Souvenir")), str(event.get("detail", "")))

func _family_child_activity(index: int, action: String) -> void:
    if index < 0 or index >= children_profiles.size():
        return
    var child: Dictionary = children_profiles[index]
    if action == "time":
        child["affection"] = clampi(int(child.get("affection", 60)) + 8, 0, 100)
        child["trust"] = clampi(int(child.get("trust", 60)) + 5, 0, 100)
        happiness = mini(100, happiness + 3)
        _log("Tu as passé un moment important avec " + str(child.get("name", "ton enfant")) + ".")
    else:
        child["school_level"] = int(child.get("school_level", 0)) + 1
        child["trust"] = clampi(int(child.get("trust", 60)) + 3, 0, 100)
        _log("Tu as encouragé " + str(child.get("name", "ton enfant")) + " dans ses projets.")
    child["last_activity"] = year
    children_profiles[index] = child
    _save_game()
    _build_ui()

func _visit_country(country_name: String, cost: int) -> void:
    if age < 18 or money < cost:
        return
    money -= cost
    if not visited_countries.has(country_name):
        visited_countries.append(country_name)
    happiness = mini(100, happiness + 12)
    travel_history.append({"year": year, "destination": country_name})
    _log("Tu as découvert " + country_name + ". Ce voyage rejoint ton histoire.")
    _save_game()
    _build_ui()

func _ensure_world() -> void:
    if world_cities.is_empty():
        world_cities = [{"name":"Laragne-Montéglin","population":4200,"development":48,"housing":96},{"name":"Gap","population":41000,"development":64,"housing":112},{"name":"Sisteron","population":7600,"development":55,"housing":103},{"name":"Marseille","population":870000,"development":78,"housing":138},{"name":"Lyon","population":520000,"development":80,"housing":145},{"name":"Paris","population":2100000,"development":92,"housing":190}]
    var international_cities: Array = [
        {"name":"Barcelone","country":"Espagne","population":1660000,"development":78,"housing":125},
        {"name":"Madrid","country":"Espagne","population":3300000,"development":82,"housing":132},
        {"name":"Rome","country":"Italie","population":2750000,"development":76,"housing":128},
        {"name":"Berlin","country":"Allemagne","population":3700000,"development":85,"housing":138},
        {"name":"Londres","country":"Royaume-Uni","population":8900000,"development":88,"housing":175},
        {"name":"Tokyo","country":"Japon","population":14000000,"development":94,"housing":190},
        {"name":"Toronto","country":"Canada","population":2900000,"development":86,"housing":165},
        {"name":"New York","country":"États-Unis","population":8400000,"development":92,"housing":210}
    ]
    for international_city in international_cities:
        if _city_data(str(international_city.name)).is_empty():
            world_cities.append(international_city)
    if world_population.is_empty():
        var names := ["Lucas","Emma","Hugo","Lina","Nathan","Chloé","Enzo","Manon","Jules","Sarah","Noah","Camille","Léo","Inès","Tom","Jade"]
        var jobs := ["Vendeur","Infirmier","Artisan","Chauffeur","Enseignant","Cuisinier","Développeur","Sans emploi","Étudiant","Commerçant"]
        for i in range(32):
            var city: Dictionary = world_cities[randi_range(0,world_cities.size()-1)]
            world_population.append({"name":names[i%names.size()] + str(i+1),"age":randi_range(18,70),"job":jobs[randi_range(0,jobs.size()-1)],"city":str(city.name),"happiness":randi_range(35,90)})
    if family_tree.is_empty():
        family_tree = [{"name":"Parent 1","role":"Parent","age":30,"alive":true},{"name":"Parent 2","role":"Parent","age":29,"alive":true}]
    if world_countries.is_empty():
        world_countries = [{"name":"France","cities":6,"development":70},{"name":"Espagne","cities":5,"development":68},{"name":"Italie","cities":5,"development":72},{"name":"Allemagne","cities":6,"development":82},{"name":"Royaume-Uni","cities":5,"development":80},{"name":"Japon","cities":6,"development":90},{"name":"Canada","cities":5,"development":78},{"name":"États-Unis","cities":8,"development":85}]

func _evolve_family_relationships() -> void:
    for i in range(family_tree.size()):
        var member: Dictionary = family_tree[i]
        if not bool(member.get("alive", true)):
            continue
        var bond := int(member.get("bond", 60))
        if str(member.get("role", "")) == "Parent" and age > 30:
            bond -= 1
        elif str(member.get("role", "")) == "Enfant":
            bond += 1 if int(member.get("age", 0)) < 18 else 0
        member["bond"] = clampi(bond + randi_range(-2, 2), 0, 100)
        family_tree[i] = member
    if randi_range(1, 100) <= 18:
        var moments := [
            {"title":"Un repas en famille","detail":"Un moment partagé renforce les liens entre les générations."},
            {"title":"Une nouvelle importante","detail":"Un proche partage un changement dans sa vie."},
            {"title":"Un désaccord familial","detail":"Une discussion difficile demande de l’écoute et du temps."},
            {"title":"Un anniversaire célébré","detail":"La famille se retrouve pour marquer une étape."}
        ]
        var moment: Dictionary = moments[randi_range(0, moments.size() - 1)]
        family_events.append({"year":year,"title":moment.title,"detail":moment.detail})
        if family_events.size() > 40:
            family_events.pop_front()
        _log("Famille : " + str(moment.title) + ". " + str(moment.detail))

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
    for child_index in range(children_profiles.size()):
        var child: Dictionary = children_profiles[child_index]
        child["age"] = int(child.get("age", 0)) + 1
        var child_age := int(child["age"])
        if child_age == 3: child["school"] = "Maternelle"
        elif child_age == 6: child["school"] = "École primaire"
        elif child_age == 11: child["school"] = "Collège"
        elif child_age == 15: child["school"] = "Lycée"
        elif child_age == 18: child["school"] = "Études supérieures / vie active"
        if child_age >= 6 and randi_range(1, 100) <= 35:
            child["school_level"] = int(child.get("school_level", 0)) + 1
        var years_since_activity := year - int(child.get("last_activity", year))
        if years_since_activity >= 2:
            child["affection"] = max(0, int(child.get("affection", 60)) - 3)
            child["trust"] = max(0, int(child.get("trust", 60)) - 2)
        children_profiles[child_index] = child
        if child_age in [3, 6, 11, 15, 18]:
            _log(str(child.get("name", "Ton enfant")) + " franchit une étape importante : " + str(child.get("school", "nouvelle étape")) + ".")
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
        {"title":"Une entreprise locale recrute","description":"Une nouvelle société ouvre dans ta région. Tu peux tenter ta chance ou poursuivre ton parcours actuel.","a":"Postuler","b":"Passer","kind":"job"},
        {"title":"Un festival arrive en ville","description":"Les commerces attendent des visiteurs. Tu peux profiter de l'événement ou tenter de gagner de l'argent avec un stand.","a":"Participer • 60 €","b":"Tenir un stand • 300 €","kind":"festival"},
        {"title":"Un proche a besoin de soutien","description":"Un membre de ta famille traverse une période difficile. Ta présence peut compter.","a":"Aider • 100 €","b":"Prendre des nouvelles","kind":"family"},
        {"title":"Une formation professionnelle","description":"Un organisme propose une formation courte qui pourrait améliorer tes perspectives de carrière.","a":"M'inscrire • 250 €","b":"Refuser","kind":"training"},
        {"title":"Un souci de santé","description":"Tu ressens une fatigue inhabituelle. Tu peux consulter ou prendre du repos, avec des conséquences différentes.","a":"Consulter • 180 €","b":"Me reposer","kind":"health"},
        {"title":"Une tension familiale","description":"Un désaccord crée une distance avec un proche. Tu peux prendre le temps de discuter ou laisser passer.","a":"Dialoguer","b":"Laisser passer","kind":"family_conflict"},
        {"title":"Une dépense imprévue","description":"Une réparation ou une facture imprévue arrive. Tu peux régler le problème tout de suite ou reporter la dépense.","a":"Régler • 220 €","b":"Reporter","kind":"expense"}
    ]
    active_world_event=events[randi_range(0,events.size()-1)]
    _log("Événement de vie : "+str(active_world_event.title)+". Une décision t'attend dans l'onglet Monde.")

func _choose_world_event(choice: int) -> void:
    if active_world_event.is_empty() or choice < 0 or choice > 1:
        return
    var kind:=str(active_world_event.get("kind",""))
    if kind=="job" and choice==0 and job=="Aucun":
        job="Employé polyvalent"
        salary=1750
        _log("Tu as obtenu un emploi grâce à l'ouverture d'une entreprise locale : 1 750 € net par mois.")
    elif kind=="job" and choice==0:
        _log("Tu as déjà un emploi. Tu décides de ne pas donner suite à cette offre.")
    elif kind=="festival" and choice==0:
        if money>=60:
            money-=60
            happiness=min(100,happiness+12)
            _log("Tu as participé au festival. Cette sortie t’a fait du bien et t’a changé les idées.")
        else:
            _log("Tu n'avais pas les 60 € nécessaires pour participer.")
    elif kind=="festival" and choice==1:
        if money>=300:
            money-=300
            money+=520
            _log("Ton stand au festival a rapporté 520 € : bénéfice net de 220 €.")
        else:
            _log("Tu n'avais pas les 300 € nécessaires pour tenir le stand.")
    elif kind=="family":
        if choice==0 and money>=100:
            money-=100
            relationship=min(100,relationship+10)
            _log("Tu as aidé financièrement un proche. Les liens familiaux se renforcent.")
        else:
            relationship=min(100,relationship+4)
            _log("Tu as pris des nouvelles de ton proche.")
    elif kind=="training":
        if choice==0 and money>=250:
            money-=250
            education+=1
            _log("Formation terminée : ton niveau de qualification progresse.")
        elif choice==0:
            _log("Tu n'avais pas les 250 € nécessaires pour financer la formation.")
        else:
            _log("Tu as choisi de ne pas suivre cette formation.")
    elif kind=="health":
        if choice==0 and money>=180:
            money-=180
            health=min(100,health+12)
            _log("Tu as consulté : ta santé s'améliore.")
        elif choice==0:
            _log("Tu n'avais pas les 180 € nécessaires pour consulter.")
        else:
            health=max(0,health-3)
            happiness=max(0,happiness-2)
            _log("Tu as choisi de ne pas consulter. Ton état de santé reste à surveiller.")
    elif kind=="family_conflict":
        if choice==0:
            relationship=min(100,relationship+8)
            happiness=min(100,happiness+4)
            _log("Vous avez pris le temps de discuter. La relation s'apaise.")
        else:
            relationship=max(0,relationship-6)
            happiness=max(0,happiness-2)
            _log("Le désaccord n'a pas été réglé et la relation se fragilise légèrement.")
    elif kind=="expense":
        if choice==0 and money>=220:
            money-=220
            _log("La dépense imprévue a été réglée : -220 €.")
        elif choice==0:
            _log("Tu n'avais pas les 220 € nécessaires. La dépense reste à prévoir.")
        else:
            happiness=max(0,happiness-2)
            _log("Tu as reporté la réparation. Il faudra y revenir.")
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
    _title("PAYS À DÉCOUVRIR")
    _label("Les voyages à l’étranger se débloquent à 18 ans. Chaque destination enrichit ton parcours.")
    var destinations := [{"name":"Espagne","cost":900,"detail":"Culture, plages et grandes villes"},{"name":"Italie","cost":1100,"detail":"Histoire, gastronomie et patrimoine"},{"name":"Allemagne","cost":1250,"detail":"Industrie et villes modernes"},{"name":"Royaume-Uni","cost":1450,"detail":"Grandes métropoles et traditions"},{"name":"Japon","cost":2600,"detail":"Technologie et culture"},{"name":"Canada","cost":3100,"detail":"Grands espaces et villes dynamiques"},{"name":"États-Unis","cost":3500,"detail":"Grand voyage et diversité des régions"}]
    _card("PAYS VISITÉS", ", ".join(visited_countries))
    for destination in destinations:
        var country_name := str(destination.name)
        _button(country_name + " • " + str(destination.detail) + " • " + _money_text(int(destination.cost)) + " €", _visit_country.bind(country_name, int(destination.cost)), age >= 18 and money >= int(destination.cost) and not visited_countries.has(country_name))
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
    travel_history.append({"year":year,"destination":destination})
    _log("Voyage : "+destination+".")
    _save_game()
    _build_ui()

func _medical_check() -> void:
    if money<120: return
    money-=120
    health=min(100,health+10)
    _log("Tu as effectué un bilan médical. Tu repars avec des conseils pour prendre soin de ta santé.")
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
    _generate_world_news()
    _evolve_life_systems()
    _evolve_deep_life_simulation()
    _simulate_living_world()
    _age_family_generation()
    _evolve_family_relationships()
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
    if job == "Aucun":
        career_unemployment_years += 1
        if not career_job_offer.is_empty() and year > career_job_offer_expiry:
            _log("La proposition d'embauche pour " + str(career_job_offer.get("name", "le poste")) + " a expiré.")
            career_job_offer = {}
            career_interview_score = 0
    if job != "Aucun":
        career_unemployment_years = 0
        career_years += 1
        if career_event_pending == "" and randi_range(1, 100) <= 45:
            var work_events := ["urgent_project", "team_conflict", "new_training", "company_change"]
            career_event_pending = work_events[randi_range(0, work_events.size() - 1)]
            career_event_year = year
            _log("Un événement professionnel demande ton attention. Consulte la rubrique Travail pour choisir comment réagir.")
        career_performance = clampi(career_performance + randi_range(-5, 7) + (discipline - 50) / 20, 0, 100)
        career_satisfaction = clampi(career_satisfaction + randi_range(-4, 3), 0, 100)
        if career_performance >= 75 and boss_relationship >= 55 and career_years >= 1 and randi_range(1, 100) <= 35:
            career_level += 1
            var promotion_raise := int(round(salary * 0.10))
            salary += promotion_raise
            career_history.append({"year": year, "title": "Promotion • niveau %d" % career_level, "detail": "Ton travail est reconnu. Augmentation de %d € net/mois." % promotion_raise})
            _log("PROMOTION ! Tes résultats et tes relations t'ont permis de progresser. Salaire : %d €/mois." % salary)
        elif career_performance < 20 and boss_relationship < 25 and randi_range(1, 100) <= 18:
            career_contract = "Avertissement"
            career_satisfaction = max(0, career_satisfaction - 8)
            _log("Ton responsable t'a adressé un avertissement : tes résultats et les tensions au travail inquiètent l'entreprise.")
        if career_satisfaction < 20:
            _log("Tu ne te sens plus épanoui dans ton travail. Une discussion ou une reconversion pourrait s'imposer.")
    var salary_before := salary
    if job != "Aucun" and career_performance >= 55 and randf_range(0.0, 1.0) < 0.12:
        salary = int(round(salary * 1.05))
        _log("Promotion ou augmentation : ton salaire mensuel passe de %d € à %d €." % [salary_before, salary])
    elif job != "Aucun" and randf_range(0.0, 1.0) < 0.035:
        salary = int(round(salary * 1.12))
        _log("Belle promotion professionnelle ! Ton salaire mensuel augmente de 12 %% et atteint %d €." % salary)
    var income := salary * 12
    var costs := int(round(monthly_cost * 12 * (1.0 + world_inflation / 100.0)))
    money += income - costs
    if age >= 18 and housing == "Chez la famille":
        happiness = min(100, happiness + 1)
    if money < 0:
        happiness = max(0, happiness - 8)
    _log("Bilan annuel : salaire reçu " + _money_text(income) + " € (" + _money_text(salary) + " € net/mois), dépenses personnelles " + _money_text(costs) + " €. Variation du compte : " + _money_text(income - costs) + " €.")
    if age == 3: _log("Tu fais tes premiers pas vers l'école maternelle.")
    elif age == 6: _log("Tu entres à l'école primaire.")
    elif age == 11: _log("Tu entres au collège.")
    elif age == 15: _log("Tu entres au lycée.")
    elif age == 18: _log("Tu deviens majeur. De nouvelles possibilités s'ouvrent.")
    elif age == 60: _log("Tu atteins une nouvelle étape de ta vie.")
    _evolve_social_network()
    if age >= 80 and randi_range(1, 100) <= 12:
        health = max(0, health - 5)
        _log("Avec l'âge, ta santé demande davantage d'attention.")
    _generate_life_event()
    year_report_text = "Année " + str(year) + " • " + str(age) + " ans\nRevenus du travail : " + _money_text(income) + " €\nDépenses annuelles : " + _money_text(costs) + " €\nActualité : " + latest_world_news + "\nSolde disponible : " + _money_text(money) + " €."
    if not life_event_pending.is_empty():
        year_report_text += "\n\nUn événement personnel t'attend après ce bilan."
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
    _log("Tu as préparé un repas équilibré. Tu as de quoi tenir une bonne partie de la journée. Dépenses : 8 €.")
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
    health = clampi(health + 1, 0, 100)
    happiness = min(100, happiness + 2)
    stress = max(0, stress - 3)
    _log("Tu as pris le temps de bien dormir. Ton moral et ton état général s'améliorent.")
    _save_game()
    _build_ui()


func _activity(label: String, health_change: int, happiness_change: int) -> void:
    health = clampi(health + health_change, 0, 100)
    happiness = clampi(happiness + happiness_change, 0, 100)
    _log(label + " : tu as pris du temps pour toi. Tu te sens différemment après cette activité.")
    _save_game()
    _build_ui()

func _read_book() -> void:
    education += 1
    happiness = min(100, happiness + 2)
    _log("Tu as lu et développé tes connaissances. Niveau d'études : " + str(education) + ".")
    _save_game()
    _build_ui()

func _study() -> void:
    education += 1
    intelligence = min(100, intelligence + 2)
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
    career_level = 1
    career_performance = clampi(45 + discipline / 5 + intelligence / 10, 0, 100)
    career_satisfaction = 60
    boss_relationship = 50
    colleague_relationship = 50
    career_years = 0
    career_contract = "CDI"
    career_history.append({"year": year, "title": "Embauche : " + job, "detail": "Salaire de départ : " + str(salary) + " € net/mois."})
    _log("Tu as obtenu un poste de " + job + " avec un salaire de " + str(salary) + " € net par mois.")
    _save_game()
    _build_ui()

func _quit_job() -> void:
    if job != "Aucun":
        career_history.append({"year": year, "title": "Fin de poste : " + job, "detail": "Tu as quitté ton emploi après %d an(s)." % career_years})
    job = "Aucun"
    salary = 0
    career_contract = "Sans emploi"
    career_years = 0
    _log("Tu as quitté ton emploi.")
    _save_game()
    _build_ui()

func _job_field() -> String:
    for item in JOBS:
        if item.name == job: return str(item.field)
    return "Aucun"

func _choose_housing(item: Dictionary) -> void:
    var previous_housing_cost := 0
    var next_housing_cost := int(item.get("cost", 0))
    for option in HOUSING:
        if str(option.get("name", "")) == housing:
            previous_housing_cost = int(option.get("cost", 0))
            break
    # monthly_cost also contains recurring costs for pets, children and vehicles.
    # Replace only the housing portion instead of erasing those other expenses.
    monthly_cost = max(0, monthly_cost - previous_housing_cost + next_housing_cost)
    housing = str(item.name)
    _log("Tu as choisi le logement : " + housing + ". Coût du logement : " + str(next_housing_cost) + " €/mois. Total des charges récurrentes : " + str(monthly_cost) + " €/mois.")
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
        social_contacts.append({"name": partner_name, "role": "Partenaire", "affection": 25, "trust": 50, "last_contact": year, "status": "Nouvelle relation", "history": ["Première rencontre"]})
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


func _parent_child_action(index: int, action: String) -> void:
    if index < 0 or index >= children_profiles.size():
        return
    var child: Dictionary = children_profiles[index]
    var child_name := str(child.get("name", "Ton enfant"))
    match action:
        "talk":
            child["affection"] = min(100, int(child.get("affection", 60)) + 7)
            child["trust"] = min(100, int(child.get("trust", 60)) + 5)
            happiness = min(100, happiness + 3)
            _log("Tu as pris le temps de discuter avec " + child_name + ". Votre complicité grandit.")
        "activity":
            if money < 20:
                return
            money -= 20
            child["affection"] = min(100, int(child.get("affection", 60)) + 10)
            child["trust"] = min(100, int(child.get("trust", 60)) + 4)
            child["last_activity"] = year
            happiness = min(100, happiness + 5)
            _log("Tu as partagé une activité avec " + child_name + ". Un beau souvenir rejoint votre histoire.")
        "study":
            if int(child.get("age", 0)) < 6:
                return
            child["school_level"] = int(child.get("school_level", 0)) + 1
            child["trust"] = min(100, int(child.get("trust", 60)) + 4)
            child["last_activity"] = year
            _log("Tu as aidé " + child_name + " dans ses apprentissages. Sa progression scolaire avance.")
    child["last_activity"] = year
    children_profiles[index] = child
    _save_game()
    _build_ui()

func _have_child() -> void:
    children += 1
    var child_names := ["Noah", "Emma", "Léo", "Jade", "Gabriel", "Louise", "Malo", "Alice", "Ethan", "Rose"]
    var talents := ["Sport", "Musique", "Sciences", "Arts", "Nature", "À découvrir"]
    var child_name: String = child_names[randi_range(0, child_names.size() - 1)]
    children_profiles.append({"name": child_name, "age": 0, "affection": 65, "trust": 60, "school": "Petite enfance", "talent": talents[randi_range(0, talents.size() - 1)], "school_level": 0, "last_activity": year})
    happiness = min(100, happiness + 8)
    monthly_cost += 120
    _log("Un enfant est arrivé dans ta famille : " + child_name + ". Son histoire personnelle commence. Les dépenses mensuelles augmentent de 120 €.")
    _save_game()
    _build_ui()

func _make_friend() -> void:
    friends += 1
    var names := ["Maxime", "Thomas", "Nathan", "Léo", "Enzo", "Julie", "Lina", "Manon", "Sarah", "Camille"]
    var new_friend: String = str(names[randi_range(0, names.size() - 1)])
    friend_names.append(new_friend)
    social_contacts.append({"name": new_friend, "role": "Ami(e)", "affection": 35, "trust": 45, "last_contact": year, "status": "Nouvelle amitié", "history": ["Première rencontre"]})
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


func _profile_page() -> void:
    _title("Profil personnel")
    _card("IDENTITÉ", "%s • %d ans\\nNé(e) en %s • %s\\n%s • %s" % [character_name, age, str(year - age), birthplace, family_background, current_city])
    _card("PERSONNALITÉ ET ÉTAT D'ESPRIT", "Intelligence : %d/100\\nDiscipline : %d/100\\nCréativité : %d/100\\nCharisme : %d/100\\nForme physique : %d/100\\nStress : %d/100" % [intelligence, discipline, creativity, charisma, fitness, stress])
    _card("IMAGE PUBLIQUE", "Réputation : %d/100\\nExpérience professionnelle : %d XP\\nExpérience de vie : %d XP\\nÉvénements marquants : %d" % [reputation, career_xp, life_skill_xp, life_milestones.size()])
    _button("Prendre du recul • réduire le stress", _life_meditate)
    _button("Faire du bénévolat • réputation +", _life_volunteer, age >= 12)
    _button("Relever un défi personnel", _life_challenge, age >= 8)
    _button("Retour à l'accueil", func(): _go_to("Accueil"))

func _skills_page() -> void:
    _title("Compétences et apprentissages")
    _label("Les compétences progressent avec tes choix. Elles ouvrent des possibilités et influencent les événements.")
    for skill_name in life_skills.keys():
        var level := int(life_skills[skill_name])
        _card(str(skill_name), "Niveau %d/100  •  %s" % [level, _stat_bar(level)])
    _title("APPRENDRE")
    _button("Cours de communication • 80 €", _train_skill.bind("Communication", 8, 80), money >= 80)
    _button("Cours de cuisine • 60 €", _train_skill.bind("Cuisine", 8, 60), money >= 60)
    _button("Apprendre l'informatique • 120 €", _train_skill.bind("Informatique", 9, 120), money >= 120)
    _button("Atelier créatif • 50 €", _train_skill.bind("Créativité", 7, 50), money >= 50)
    _button("Formation gestion • 150 €", _train_skill.bind("Gestion", 9, 150), money >= 150)
    _button("Entraînement sportif • gratuit", _train_skill.bind("Sport", 5, 0))
    _button("Pratiquer la mécanique • gratuit", _train_skill.bind("Mécanique", 5, 0), age >= 10)
    _button("Développer son leadership • 100 €", _train_skill.bind("Leadership", 7, 100), money >= 100)
    _button("Retour à l'accueil", func(): _go_to("Accueil"))

func _goals_page() -> void:
    _title("Objectifs de vie")
    _label("Choisis tes ambitions. Certaines demandent du temps, des efforts et plusieurs décisions.")
    if life_goals.is_empty():
        _card("Aucun objectif actif", "Ajoute un objectif pour donner une direction à ton parcours.")
    for i in range(life_goals.size()):
        var goal: Dictionary = life_goals[i]
        _card(str(goal.get("title", "Objectif")), str(goal.get("description", "")) + "\\nProgression : %d/%d" % [int(goal.get("progress", 0)), int(goal.get("target", 1))] + ("\\nTERMINÉ" if bool(goal.get("done", false)) else ""))
    _title("CHOISIR UNE AMBITION")
    _button("Épargner 10 000 €", _add_life_goal.bind("Épargne de sécurité", "Mettre 10 000 € de côté.", "money", 10000))
    _button("Atteindre 80 de forme physique", _add_life_goal.bind("Être en excellente forme", "Développer une bonne condition physique.", "fitness", 80))
    _button("Atteindre 80 de réputation", _add_life_goal.bind("Construire une réputation", "Gagner la confiance et le respect des autres.", "reputation", 80))
    _button("Développer une compétence à 50", _add_life_goal.bind("Devenir compétent", "Atteindre le niveau 50 dans une compétence.", "skill", 50))
    _button("Obtenir une promotion", _add_life_goal.bind("Évoluer professionnellement", "Obtenir une promotion dans ta carrière.", "career", 1), job != "Aucun")
    _title("RÉUSSITES")
    if life_achievements.is_empty():
        _label("Tes réussites apparaîtront ici.")
    for achievement in life_achievements:
        _card("🏆 " + str(achievement), "Une étape importante de ton histoire.")
    _button("Retour à l'accueil", func(): _go_to("Accueil"))

func _train_skill(skill_name: String, gain: int, cost: int) -> void:
    if money < cost or not life_skills.has(skill_name):
        return
    money -= cost
    life_skills[skill_name] = min(100, int(life_skills[skill_name]) + gain)
    life_skill_xp += gain * 10
    happiness = min(100, happiness + 2)
    _log("Tu as travaillé ta compétence « " + skill_name + " ». Nouveau niveau : " + str(life_skills[skill_name]) + "/100.")
    _check_life_goals()
    _save_game()
    _build_ui()

func _life_meditate() -> void:
    stress = max(0, stress - 15)
    happiness = min(100, happiness + 5)
    _log("Tu as pris du temps pour toi. Ton stress diminue.")
    _save_game()
    _build_ui()

func _life_volunteer() -> void:
    reputation = min(100, reputation + 5)
    happiness = min(100, happiness + 4)
    life_skill_xp += 5
    _log("Tu as donné de ton temps à une association. Ta réputation progresse.")
    _check_life_goals()
    _save_game()
    _build_ui()

func _life_challenge() -> void:
    var roll := randi_range(1, 3)
    if roll == 1:
        discipline = min(100, discipline + 4)
        _log("Tu as tenu ton engagement personnel. Ta discipline progresse.")
    elif roll == 2:
        creativity = min(100, creativity + 4)
        _log("Tu as essayé une activité nouvelle. Ta créativité progresse.")
    else:
        fitness = min(100, fitness + 4)
        _log("Tu as relevé un défi physique. Ta forme progresse.")
    stress = min(100, stress + 2)
    life_skill_xp += 8
    _check_life_goals()
    _save_game()
    _build_ui()

func _add_life_goal(title_text: String, description: String, kind: String, target_value: int) -> void:
    for existing in life_goals:
        if str(existing.get("title", "")) == title_text:
            _log("Cet objectif est déjà dans ta liste.")
            _save_game()
            _build_ui()
            return
    life_goals.append({"title": title_text, "description": description, "kind": kind, "target": target_value, "progress": 0, "done": false})
    _log("Nouvel objectif : " + title_text + ".")
    _check_life_goals()
    _save_game()
    _build_ui()

func _check_life_goals() -> void:
    for i in range(life_goals.size()):
        var goal: Dictionary = life_goals[i]
        if bool(goal.get("done", false)):
            continue
        var kind := str(goal.get("kind", ""))
        var progress := 0
        match kind:
            "money": progress = money
            "fitness": progress = fitness
            "reputation": progress = reputation
            "career": progress = career_xp
            "skill":
                for value in life_skills.values():
                    progress = max(progress, int(value))
        goal["progress"] = progress
        if progress >= int(goal.get("target", 1)):
            goal["done"] = true
            var title_text := str(goal.get("title", "Objectif"))
            life_achievements.append(title_text)
            happiness = min(100, happiness + 8)
            reputation = min(100, reputation + 2)
            _log("Objectif accompli : " + title_text + " ! Tu remportes une réussite.")
        life_goals[i] = goal

func _evolve_life_systems() -> void:
    stress = clampi(stress + randi_range(-5, 8) + (10 if money < 0 else 0), 0, 100)
    if stress >= 75:
        happiness = max(0, happiness - 4)
        _log("Le stress s'accumule et commence à peser sur ton moral.")
    if fitness >= 70 and age < 65:
        health = min(100, health + 2)
    elif fitness < 25:
        health = max(0, health - 2)
    if intelligence >= 70 and education > 0 and job != "Aucun":
        career_xp += 2
    if discipline >= 70:
        career_xp += 1
    if reputation >= 75 and job != "Aucun" and randi_range(1, 100) <= 12:
        salary = int(round(salary * 1.03))
        _log("Ta bonne réputation t'aide à obtenir une augmentation.")
    _check_life_goals()
    if age in [18, 25, 40, 60, 75] and not life_milestones.has(age):
        life_milestones.append(age)
        _log("Étape de vie : tu as atteint " + str(age) + " ans. Ton parcours prend un nouveau tournant.")
    if age >= 18 and life_achievements.size() >= 5 and not life_achievements.has("Parcours remarquable"):
        life_achievements.append("Parcours remarquable")
        _log("🏆 Tu as construit un parcours remarquable.")





func _career_event_description() -> String:
    match career_event_pending:
        "urgent_project":
            return "Un projet urgent arrive dans l'entreprise. Ton implication pourrait être remarquée, mais la charge de travail sera importante."
        "team_conflict":
            return "Une tension oppose deux collègues. Ta réaction peut influencer l'ambiance et ta réputation."
        "new_training":
            return "L'entreprise propose une formation interne. C'est une occasion de progresser, mais elle demande un effort supplémentaire."
        "company_change":
            return "L'entreprise réorganise ses équipes. Tu peux t'adapter et montrer ta polyvalence, ou rester prudent."
    return "Une situation inattendue se présente au travail."

func _career_event_positive() -> void:
    if career_event_pending == "" or job == "Aucun":
        return
    match career_event_pending:
        "urgent_project":
            career_performance = min(100, career_performance + 12)
            stress = min(100, stress + 10)
            career_xp += 5
            _log("Tu as pris en charge le projet urgent. Tes efforts sont remarqués, mais tu ressors fatigué.")
        "team_conflict":
            colleague_relationship = min(100, colleague_relationship + 12)
            reputation = min(100, reputation + 5)
            _log("Tu as aidé à apaiser le conflit. Les collègues apprécient ton attitude.")
        "new_training":
            intelligence = min(100, intelligence + 4)
            career_performance = min(100, career_performance + 6)
            career_xp += 6
            _log("Tu as suivi la formation et renforcé tes compétences professionnelles.")
        "company_change":
            career_performance = min(100, career_performance + 8)
            boss_relationship = min(100, boss_relationship + 5)
            _log("Tu t'es adapté à la réorganisation et ton responsable l'a remarqué.")
    career_event_pending = ""
    _save_game()
    _build_ui()

func _career_event_safe() -> void:
    if career_event_pending == "":
        return
    match career_event_pending:
        "urgent_project":
            career_satisfaction = max(0, career_satisfaction - 2)
            _log("Tu as choisi de ne pas prendre de responsabilités supplémentaires.")
        "team_conflict":
            stress = max(0, stress - 2)
            _log("Tu restes neutre et évites de prendre parti dans le conflit.")
        "new_training":
            _log("Tu déclines la formation pour le moment.")
        "company_change":
            _log("Tu conserves tes habitudes pendant la réorganisation.")
    career_event_pending = ""
    _save_game()
    _build_ui()

func _career_open_interview() -> void:
    if age < 16 or job != "Aucun":
        return
    var candidates: Array = []
    for item in JOBS:
        if age >= int(item.get("min_age", 18)) and education >= int(item.get("study", 0)):
            candidates.append(item)
    if candidates.is_empty():
        _log("Aucune offre ne correspond encore à ton âge et à ton niveau d'études.")
    else:
        var offer: Dictionary = candidates[randi_range(0, candidates.size() - 1)]
        career_applications += 1
        career_interview_score = clampi(35 + int(charisma / 3) + int(intelligence / 5) + int(discipline / 5) + randi_range(-18, 18), 0, 100)
        _log("Tu passes un entretien pour " + str(offer.get("name", "un poste")) + ". Résultat : %d/100." % career_interview_score)
        if career_interview_score >= 55:
            career_job_offer = offer.duplicate(true)
            career_job_offer_expiry = year + 1
            _log("L'entretien est concluant : une proposition d'embauche t'est faite.")
        else:
            career_job_offer = {}
            _log("L'entreprise ne retient pas ta candidature.")
    _save_game()
    _build_ui()

func _career_accept_offer() -> void:
    if career_job_offer.is_empty() or job != "Aucun":
        return
    job = str(career_job_offer.get("name", "Employé"))
    salary = int(career_job_offer.get("salary", 0))
    career_level = 1
    career_performance = clampi(career_interview_score, 40, 85)
    career_satisfaction = 60
    boss_relationship = 50
    colleague_relationship = 50
    career_years = 0
    career_warning_count = 0
    career_contract = "CDI"
    career_history.append({"year": year, "title": "Embauche : " + job, "detail": "Entretien réussi • salaire : %d €/mois." % salary})
    career_job_offer = {}
    career_interview_score = 0
    career_unemployment_years = 0
    _log("Tu acceptes le poste de " + job + ".")
    _save_game()
    _build_ui()

func _career_decline_offer() -> void:
    career_job_offer = {}
    career_interview_score = 0
    _log("Tu as refusé la proposition d'embauche.")
    _save_game()
    _build_ui()

func _career_start_retraining() -> void:
    if job == "Aucun":
        return
    career_retraining_field = "Nouveau secteur"
    career_retraining_progress = 0
    _log("Tu envisages une reconversion. Trois étapes de formation seront nécessaires.")
    _save_game()
    _build_ui()

func _career_retraining_step() -> void:
    if career_retraining_field == "" or money < 250:
        return
    money -= 250
    career_retraining_progress += 1
    education += 1
    intelligence = min(100, intelligence + 2)
    if career_retraining_progress >= 3:
        career_history.append({"year": year, "title": "Formation de reconversion validée", "detail": "Nouvelles qualifications acquises."})
        career_retraining_field = ""
        career_retraining_progress = 0
        _log("Ta formation de reconversion est terminée. Tu peux postuler à d'autres métiers.")
    else:
        _log("Étape de formation validée (%d/3)." % career_retraining_progress)
    _save_game()
    _build_ui()

func _career_train() -> void:
    if job == "Aucun":
        return
    career_performance = clampi(career_performance + randi_range(5, 10), 0, 100)
    discipline = min(100, discipline + 2)
    career_xp += 3
    _log("Tu as travaillé tes compétences et préparé tes prochaines responsabilités. Performance : %d/100." % career_performance)
    _save_game()
    _build_ui()

func _career_negotiate() -> void:
    if job == "Aucun":
        return
    var chance := career_performance + boss_relationship + charisma - 100
    if chance >= 65:
        var increase: int = max(40, int(round(salary * 0.05)))
        salary += increase
        career_satisfaction = min(100, career_satisfaction + 5)
        career_history.append({"year": year, "title": "Augmentation négociée", "detail": "+" + str(increase) + " € net/mois."})
        _log("Ta demande est acceptée : +%d € net par mois." % increase)
    else:
        boss_relationship = max(0, boss_relationship - 5)
        _log("Ton responsable refuse pour le moment. Améliore tes résultats et la relation professionnelle avant de renégocier.")
    _save_game()
    _build_ui()

func _career_teamwork() -> void:
    if job == "Aucun":
        return
    colleague_relationship = min(100, colleague_relationship + 12)
    career_satisfaction = min(100, career_satisfaction + 4)
    reputation = min(100, reputation + 2)
    _log("Tu as aidé tes collègues et renforcé l'esprit d'équipe.")
    _save_game()
    _build_ui()

func _career_boss_meeting() -> void:
    if job == "Aucun":
        return
    boss_relationship = min(100, boss_relationship + 8)
    career_satisfaction = min(100, career_satisfaction + 3)
    _log("Tu as échangé avec ton responsable sur ton travail et tes objectifs.")
    _save_game()
    _build_ui()

func _career_seek_promotion() -> void:
    if job == "Aucun":
        return
    if career_performance >= 70 and boss_relationship >= 60 and career_years >= 1:
        career_level += 1
        var increase: int = max(75, int(round(salary * 0.08)))
        salary += increase
        career_performance = max(50, career_performance - 8)
        career_history.append({"year": year, "title": "Évolution professionnelle • niveau %d" % career_level, "detail": "Nouvelles responsabilités. +%d € net/mois." % increase})
        _log("Ta candidature interne est acceptée ! Tu prends de nouvelles responsabilités.")
    else:
        career_applications += 1
        _log("Pas encore : il te faut au moins un an d'ancienneté, 70/100 en performance et 60/100 de relation avec ton responsable.")
    _save_game()
    _build_ui()

func _social_contact_action(index: int, action: String) -> void:
    if index < 0 or index >= social_contacts.size():
        return
    var contact: Dictionary = social_contacts[index]
    var contact_name := str(contact.get("name", "ce proche"))
    var affection := int(contact.get("affection", 50))
    var trust := int(contact.get("trust", 50))
    if action == "call":
        affection = min(100, affection + 7)
        trust = min(100, trust + 3)
        social_need = min(100, social_need + 8)
        _log("Tu as pris des nouvelles de " + contact_name + ". Votre lien se renforce.")
    elif action == "activity":
        if money < 20:
            return
        money -= 20
        affection = min(100, affection + 12)
        trust = min(100, trust + 5)
        happiness = min(100, happiness + 6)
        _log("Tu as partagé un bon moment avec " + contact_name + ".")
    elif action == "apology":
        affection = min(100, affection + 5)
        trust = min(100, trust + 12)
        stress = max(0, stress - 4)
        _log("Tu as présenté tes excuses à " + contact_name + " et essayé de rétablir la confiance.")
    contact["affection"] = affection
    contact["trust"] = trust
    contact["last_contact"] = year
    var history: Array = contact.get("history", [])
    history.append("Année %d : %s" % [year, action])
    if history.size() > 12:
        history.pop_front()
    contact["history"] = history
    social_contacts[index] = contact
    _check_social_milestones(contact_name, affection, trust)
    _save_game()
    _build_ui()

func _family_contact_action(role: String) -> void:
    if not family_relationships.has(role):
        return
    family_relationships[role] = min(100, int(family_relationships[role]) + 8)
    relationship = min(100, relationship + 3)
    happiness = min(100, happiness + 3)
    _log("Tu as consacré du temps à " + role.to_lower() + ". Le lien familial s'améliore.")
    _save_game()
    _build_ui()

func _evolve_social_network() -> void:
    for i in range(social_contacts.size()):
        var contact: Dictionary = social_contacts[i]
        var affection := int(contact.get("affection", 50))
        var trust := int(contact.get("trust", 50))
        var last_contact := int(contact.get("last_contact", year))
        var years_without_contact: int = max(0, year - last_contact)
        if years_without_contact >= 2:
            affection = max(0, affection - min(8, years_without_contact))
            trust = max(0, trust - 2)
        elif years_without_contact == 0:
            affection = min(100, affection + 1)
        if affection <= 15 and trust <= 20:
            contact["status"] = "Éloigné"
        elif affection >= 75 and trust >= 70:
            contact["status"] = "Lien très fort"
        else:
            contact["status"] = "Relation entretenue"
        contact["affection"] = affection
        contact["trust"] = trust
        social_contacts[i] = contact
    for role in family_relationships.keys():
        var bond := int(family_relationships[role])
        if randi_range(1, 100) <= 20:
            bond = max(0, bond - 1)
        family_relationships[role] = bond

func _check_social_milestones(contact_name: String, affection: int, trust: int) -> void:
    if affection >= 90 and trust >= 85:
        var achievement := "Lien indéfectible avec " + contact_name
        if not life_achievements.has(achievement):
            life_achievements.append(achievement)
            happiness = min(100, happiness + 5)
            _log("🏆 Tu as construit une relation exceptionnelle avec " + contact_name + ".")

func _log(message: String) -> void:
    journal.push_front({"year": year, "text": message})
    if journal.size() > 40:
        journal.pop_back()

func _money_text(value: int) -> String:
    return String.num_int64(value)

func _save_game() -> void:
    var data := {
        "age": age, "year": year, "money": money, "job": job, "salary": salary,
        "housing": housing, "character_name": character_name, "education": education,
        "health": health, "happiness": happiness, "nutrition": nutrition, "hygiene": hygiene, "social_need": social_need,
        "relationship": relationship, "partner": partner, "partner_name": partner_name, "partner_affection": partner_affection, "friend_names": friend_names, "mafia_rank": mafia_rank, "mafia_respect": mafia_respect, "mafia_influence": mafia_influence, "mafia_crew": mafia_crew, "mafia_heat": mafia_heat, "children": children, "children_profiles": children_profiles,
        "friends": friends, "car": car, "business": business, "business_monthly_profit": business_monthly_profit, "business_employees": business_employees, "business_associates": business_associates, "business_level": business_level, "business_debt": business_debt, "social_account_created": social_account_created, "social_platform": social_platform, "social_followers": social_followers, "social_posts": social_posts, "social_reputation": social_reputation, "social_partnerships": social_partnerships,
        "monthly_cost": monthly_cost, "journal": journal, "world_economy": world_economy, "world_inflation": world_inflation, "world_tech": world_tech, "world_climate": world_climate, "latest_world_news": latest_world_news, "world_news_history": world_news_history, "owned_properties": owned_properties, "rental_properties": rental_properties,
        "world_population": world_population, "world_cities": world_cities, "active_world_event": active_world_event, "family_tree": family_tree, "family_events": family_events, "world_countries": world_countries, "visited_countries": visited_countries, "travel_history": travel_history, "current_city": current_city, "city_development": city_development, "city_housing_index": city_housing_index, "insurance_level": insurance_level,
        "year_report_pending": year_report_pending, "year_report_text": year_report_text, "pets": pets, "zoo_open": zoo_open, "zoo_level": zoo_level, "zoo_animals": zoo_animals, "zoo_visitors": zoo_visitors,
        "vehicle_collection": vehicle_collection, "vehicle_museum_open": vehicle_museum_open, "museum_ticket_price": museum_ticket_price, "museum_visitors": museum_visitors,
        "flea_market_inventory": flea_market_inventory, "antique_shop_open": antique_shop_open, "auction_lots": auction_lots, "appraisal_skill": appraisal_skill, "real_estate_agency": real_estate_agency, "property_manager": property_manager, "agency_level": agency_level, "legal_cases": legal_cases, "character_gender": character_gender, "character_skin": character_skin, "character_hair_style": character_hair_style, "character_hair_color": character_hair_color, "character_eye_color": character_eye_color, "character_body_type": character_body_type, "character_clothing_style": character_clothing_style, "character_accessory": character_accessory, "birthplace": birthplace, "family_background": family_background, "character_created": character_created,
        "intelligence": intelligence, "discipline": discipline, "creativity": creativity, "charisma": charisma,
        "fitness": fitness, "stress": stress, "reputation": reputation, "career_xp": career_xp,
        "life_skill_xp": life_skill_xp, "life_skills": life_skills, "life_goals": life_goals,
        "life_achievements": life_achievements, "life_milestones": life_milestones, "life_events_seen": life_events_seen,
        "life_path_version": 4,
        "debt_personal": debt_personal, "credit_score": credit_score, "savings_goal": savings_goal,
        "savings_goal_name": savings_goal_name, "life_choices_count": life_choices_count,
        "random_life_event_cooldown": random_life_event_cooldown, "life_legacy": life_legacy,
        "life_event_pending": life_event_pending, "life_event_history": life_event_history,
        "social_contacts": social_contacts, "family_relationships": family_relationships,
        "social_events_count": social_events_count,
        "career_level": career_level, "career_performance": career_performance,
        "career_satisfaction": career_satisfaction, "boss_relationship": boss_relationship,
        "colleague_relationship": colleague_relationship, "career_years": career_years,
        "career_contract": career_contract, "career_history": career_history,
        "career_applications": career_applications,
        "career_interview_score": career_interview_score, "career_job_offer": career_job_offer,
        "career_job_offer_expiry": career_job_offer_expiry, "career_retraining_field": career_retraining_field,
        "career_retraining_progress": career_retraining_progress, "career_warning_count": career_warning_count,
        "career_unemployment_years": career_unemployment_years, "career_event_pending": career_event_pending, "career_event_year": career_event_year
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
        intelligence = clampi(int(parsed.get("intelligence", 50)), 0, 100)
        discipline = clampi(int(parsed.get("discipline", 50)), 0, 100)
        creativity = clampi(int(parsed.get("creativity", 50)), 0, 100)
        charisma = clampi(int(parsed.get("charisma", 50)), 0, 100)
        fitness = clampi(int(parsed.get("fitness", 50)), 0, 100)
        stress = clampi(int(parsed.get("stress", 20)), 0, 100)
        reputation = clampi(int(parsed.get("reputation", 50)), 0, 100)
        career_xp = int(parsed.get("career_xp", 0))
        life_skill_xp = int(parsed.get("life_skill_xp", 0))
        var saved_skills: Variant = parsed.get("life_skills", life_skills)
        if saved_skills is Dictionary:
            for skill_name in life_skills.keys():
                life_skills[skill_name] = clampi(int(saved_skills.get(skill_name, 0)), 0, 100)
        var saved_goals: Variant = parsed.get("life_goals", [])
        life_goals = saved_goals if saved_goals is Array else []
        var saved_achievements: Variant = parsed.get("life_achievements", [])
        life_achievements = saved_achievements if saved_achievements is Array else []
        var saved_milestones: Variant = parsed.get("life_milestones", [])
        life_milestones = saved_milestones if saved_milestones is Array else []
        var saved_seen: Variant = parsed.get("life_events_seen", [])
        life_events_seen = saved_seen if saved_seen is Array else []
        life_path_version = int(parsed.get("life_path_version", 1))
        mental_health = clampi(int(parsed.get("mental_health", 75)), 0, 100)
        lifestyle_balance = clampi(int(round((happiness + mental_health) / 2.0)), 0, 100)
        debt_personal = maxi(0, int(parsed.get("debt_personal", 0)))
        credit_score = clampi(int(parsed.get("credit_score", 650)), 300, 850)
        savings_goal = maxi(0, int(parsed.get("savings_goal", 0)))
        savings_goal_name = str(parsed.get("savings_goal_name", ""))
        life_choices_count = maxi(0, int(parsed.get("life_choices_count", 0)))
        random_life_event_cooldown = maxi(0, int(parsed.get("random_life_event_cooldown", 0)))
        life_legacy = maxi(0, int(parsed.get("life_legacy", 0)))
        var saved_life_event: Variant = parsed.get("life_event_pending", {})
        life_event_pending = saved_life_event if saved_life_event is Dictionary else {}
        var saved_life_event_history: Variant = parsed.get("life_event_history", [])
        life_event_history = saved_life_event_history if saved_life_event_history is Array else []
        var saved_contacts: Variant = parsed.get("social_contacts", [])
        social_contacts = saved_contacts if saved_contacts is Array else []
        var saved_world_countries: Variant = parsed.get("world_countries", [])
        world_countries = saved_world_countries if saved_world_countries is Array else []
        var saved_family_events: Variant = parsed.get("family_events", [])
        family_events = saved_family_events if saved_family_events is Array else []
        var saved_family_tree: Variant = parsed.get("family_tree", [])
        family_tree = saved_family_tree if saved_family_tree is Array else []
        var saved_visited_countries: Variant = parsed.get("visited_countries", ["France"])
        visited_countries = saved_visited_countries if saved_visited_countries is Array else ["France"]
        var saved_family: Variant = parsed.get("family_relationships", family_relationships)
        if saved_family is Dictionary:
            for family_role in family_relationships.keys():
                family_relationships[family_role] = clampi(int(saved_family.get(family_role, family_relationships[family_role])), 0, 100)
        social_events_count = int(parsed.get("social_events_count", 0))
        career_level = int(parsed.get("career_level", 1))
        career_performance = clampi(int(parsed.get("career_performance", 50)), 0, 100)
        career_satisfaction = clampi(int(parsed.get("career_satisfaction", 60)), 0, 100)
        boss_relationship = clampi(int(parsed.get("boss_relationship", 50)), 0, 100)
        colleague_relationship = clampi(int(parsed.get("colleague_relationship", 50)), 0, 100)
        career_years = int(parsed.get("career_years", 0))
        career_contract = str(parsed.get("career_contract", "CDI" if str(parsed.get("job", "Aucun")) != "Aucun" else "Sans emploi"))
        var saved_career_history: Variant = parsed.get("career_history", [])
        career_history = saved_career_history if saved_career_history is Array else []
        career_applications = int(parsed.get("career_applications", 0))
        career_interview_score = int(parsed.get("career_interview_score", 0))
        var saved_offer: Variant = parsed.get("career_job_offer", {})
        career_job_offer = saved_offer if saved_offer is Dictionary else {}
        career_job_offer_expiry = int(parsed.get("career_job_offer_expiry", 0))
        career_retraining_field = str(parsed.get("career_retraining_field", ""))
        career_retraining_progress = int(parsed.get("career_retraining_progress", 0))
        career_warning_count = int(parsed.get("career_warning_count", 0))
        career_unemployment_years = int(parsed.get("career_unemployment_years", 0))
        career_event_pending = str(parsed.get("career_event_pending", ""))
        career_event_year = int(parsed.get("career_event_year", 0))
        education = int(parsed.get("education", 0))
        health = int(parsed.get("health", 100))
        happiness = int(parsed.get("happiness", 75))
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
        var saved_children: Variant = parsed.get("children_profiles", [])
        children_profiles = saved_children if saved_children is Array else []
        while children_profiles.size() < children:
            var legacy_index := children_profiles.size()
            children_profiles.append({"name": "Enfant " + str(legacy_index + 1), "age": 0, "affection": 60, "trust": 60, "school": "Petite enfance", "talent": "À découvrir", "school_level": 0, "last_activity": year})
        friends = int(parsed.get("friends", 2))
        car = str(parsed.get("car", "Aucun véhicule"))
        business = str(parsed.get("business", ""))
        business_monthly_profit = int(parsed.get("business_monthly_profit", 0))
        business_employees = int(parsed.get("business_employees", 0))
        business_associates = int(parsed.get("business_associates", 0))
        business_level = int(parsed.get("business_level", 1))
        business_debt = int(parsed.get("business_debt", 0))
        social_account_created = bool(parsed.get("social_account_created", false))
        social_platform = str(parsed.get("social_platform", "LifeNet"))
        social_followers = int(parsed.get("social_followers", 0))
        social_reputation = int(parsed.get("social_reputation", 50))
        social_partnerships = int(parsed.get("social_partnerships", 0))
        var saved_social_posts = parsed.get("social_posts", [])
        if saved_social_posts is Array:
            social_posts = saved_social_posts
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


func _open_update_menu() -> void:
    var dialog := ConfirmationDialog.new()
    dialog.title = "LIFE PATH — MISES À JOUR"
    dialog.dialog_text = "Que souhaites-tu faire ?"
    dialog.ok_button_text = "VÉRIFIER"
    dialog.cancel_button_text = "TÉLÉCHARGER"
    dialog.get_ok_button().custom_minimum_size = Vector2(0, 52)
    dialog.get_cancel_button().custom_minimum_size = Vector2(0, 52)
    dialog.confirmed.connect(func():
        dialog.queue_free()
        _check_for_updates(true)
    )
    dialog.canceled.connect(func():
        dialog.queue_free()
        var result := OS.shell_open("https://github.com/thomasbertrand06260-hue/Life-path-android/actions")
        if result != OK:
            _show_update_message("Ouverture impossible", "Ouvre GitHub puis le dépôt LIFE-PATH, rubrique Actions.")
    )
    add_child(dialog)
    dialog.popup_centered(_update_dialog_size(0.38))


func _check_for_updates(show_dialog: bool = true) -> void:
    if _update_request_active or _update_download_active:
        if show_dialog:
            _show_update_message("Vérification en cours", "Une recherche ou un téléchargement est déjà en cours.")
        return
    if show_dialog:
        _show_update_message("Recherche de mise à jour", "Connexion à GitHub en cours…")
    _update_request_active = true
    var request := HTTPRequest.new()
    request.timeout = 20.0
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
            _show_update_message("Mise à jour", "GitHub est inaccessible pour le moment. Réessaie plus tard.")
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
    var installed_version := str(ProjectSettings.get_setting("application/config/version", "2.1.0"))
    if _is_newer_version(latest_version, installed_version):
        var apk_url := ""
        var assets: Array = release.get("assets", [])
        for asset in assets:
            if asset is Dictionary and str(asset.get("name", "")).to_lower().ends_with(".apk"):
                apk_url = str(asset.get("browser_download_url", ""))
                break
        if apk_url.is_empty():
            if show_dialog:
                _show_update_message("Mise à jour indisponible", "La version " + latest_version + " est publiée, mais son fichier APK n'est pas encore disponible.")
            return
        _download_update(apk_url, latest_version)
    elif show_dialog:
        _show_update_message("LIFE PATH est à jour", "Tu utilises la version " + installed_version + ". Aucune mise à jour n'est disponible.")


func _download_update(apk_url: String, latest_version: String) -> void:
    if _update_download_active:
        return
    _update_download_active = true
    var update_dir := ProjectSettings.globalize_path("user://updates")
    var dir_error := DirAccess.make_dir_recursive_absolute(update_dir)
    if dir_error != OK and dir_error != ERR_ALREADY_EXISTS:
        _update_download_active = false
        _show_update_message("Téléchargement impossible", "Impossible de préparer le dossier de mise à jour.")
        return
    _downloaded_update_path = update_dir.path_join("LIFE-PATH-" + latest_version + ".apk")
    var request := HTTPRequest.new()
    request.timeout = 180.0
    request.download_file = _downloaded_update_path
    add_child(request)
    request.request_completed.connect(_on_update_download_completed.bind(latest_version, request))
    var error := request.request(apk_url)
    if error != OK:
        _update_download_active = false
        request.queue_free()
        _show_update_message("Téléchargement impossible", "Le téléchargement n'a pas pu démarrer. Vérifie ta connexion puis réessaie.")


func _on_update_download_completed(result: int, response_code: int, _headers: PackedStringArray, _body: PackedByteArray, latest_version: String, request: HTTPRequest) -> void:
    _update_download_active = false
    request.queue_free()
    if result != HTTPRequest.RESULT_SUCCESS or response_code < 200 or response_code >= 300:
        _show_update_message("Échec du téléchargement", "La mise à jour n'a pas pu être téléchargée complètement. Tu peux réessayer au prochain démarrage.")
        return
    if not FileAccess.file_exists(_downloaded_update_path):
        _show_update_message("Fichier introuvable", "Le téléchargement est terminé, mais le fichier APK est introuvable.")
        return
    var apk := FileAccess.open(_downloaded_update_path, FileAccess.READ)
    if apk == null or apk.get_length() < 1024 * 1024:
        _show_update_message("Fichier invalide", "Le fichier téléchargé semble incomplet. Aucune installation n'a été lancée.")
        return
    _show_download_ready(latest_version)


func _update_dialog_size(height_ratio: float = 0.42) -> Vector2i:
    var viewport_size := get_viewport_rect().size
    var dialog_width := int(clampf(viewport_size.x * 0.92, 280.0, 520.0))
    var dialog_height := int(clampf(viewport_size.y * height_ratio, 220.0, 460.0))
    return Vector2i(dialog_width, dialog_height)


func _show_download_ready(latest_version: String) -> void:
    var dialog := ConfirmationDialog.new()
    dialog.title = "MISE À JOUR DISPONIBLE"
    dialog.dialog_text = "Une nouvelle version (" + latest_version + ") est disponible.\n\nAppuie sur OUVRIR pour accéder à la page officielle et télécharger l'APK. Android te demandera ensuite de confirmer l'installation."
    dialog.ok_button_text = "OUVRIR"
    dialog.cancel_button_text = "PLUS TARD"
    dialog.get_ok_button().custom_minimum_size = Vector2(0, 52)
    dialog.get_cancel_button().custom_minimum_size = Vector2(0, 52)
    dialog.confirmed.connect(func():
        var result := OS.shell_open(RELEASES_PAGE)
        if result != OK:
            _show_update_message("Ouverture impossible", "Ouvre cette adresse dans ton navigateur : " + RELEASES_PAGE)
    )
    add_child(dialog)
    dialog.popup_centered(_update_dialog_size(0.48))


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


func _show_update_message(heading: String, message: String) -> void:
    var dialog := AcceptDialog.new()
    dialog.title = heading
    dialog.dialog_text = message
    dialog.get_ok_button().text = "OK"
    dialog.get_ok_button().custom_minimum_size = Vector2(0, 50)
    add_child(dialog)
    dialog.confirmed.connect(dialog.queue_free)
    dialog.canceled.connect(dialog.queue_free)
    dialog.popup_centered(_update_dialog_size(0.38))
