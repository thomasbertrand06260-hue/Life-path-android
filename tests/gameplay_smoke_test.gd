extends SceneTree

func _initialize() -> void:
    call_deferred("_run_tests")

func _run_tests() -> void:
    var game = load("res://scripts/main.gd").new()
    root.add_child(game)
    await process_frame

    game.character_created = true
    game.age = 25
    game.year = 2026
    game.money = 1000
    game.job = "Testeur"
    game.salary = 2000
    game.monthly_cost = 500
    game.business = ""
    game.rental_properties.clear()
    game.active_world_event = {}
    game.year_report_pending = false

    game._live_year()
    assert(game.age == 26, "L'âge doit progresser d'une année.")
    assert(game.year == 2027, "L'année doit progresser d'une année.")
    assert(game.money >= 17000, "Le salaire annuel doit être crédité après les charges.")
    assert(game.year_report_pending, "Le bilan annuel doit bloquer l'année suivante.")

    var age_before = game.age
    game._live_year()
    assert(game.age == age_before, "Un double appui ne doit pas faire avancer une deuxième année.")

    game.year_report_pending = false
    game.job = "Aucun"
    game.salary = 0
    game.age = 15
    game.education = 0
    game._choose_job({"name":"Vendeur","salary":1650,"min_age":16,"study":0,"field":"Commerce"})
    assert(game.job == "Aucun", "Un métier ne doit pas être accessible avant l'âge minimum.")

    print("LIFE PATH: tests de progression, revenus, verrouillage annuel et éligibilité métier réussis.")
    quit(0)
