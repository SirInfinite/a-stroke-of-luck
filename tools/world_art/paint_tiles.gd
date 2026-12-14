extends SceneTree
## Offline 48 px atlas painter. Rebuild with --headless --script tools/world_art/paint_tiles.gd.
const ROOT := "res://assets/world/atelier/"
const KITS := {
	"meadow": ["50945e", "438459", "377054", "31664c", "97b953", "235744"],
	"desert": ["cda56d", "bc915e", "ad8052", "a07449", "f2c078", "885240"],
	"autumn": ["b18043", "a4713f", "92603c", "86553b", "f4af37", "773528"],
	"snow": ["799caf", "6a8ca4", "56788f", "4d6a84", "afcfd9", "455779"],
	"swamp": ["39745f", "316855", "2e594a", "284f47", "9bac4d", "143c3b"],
	"volcanic": ["5d5364", "524957", "494355", "413c4a", "9c7475", "322b3f"]
}
const MARKS := {
	"meadow": ["..+...+", "+.++.+.", ".+-+-..", "..---.."],
	"desert": [".......++", "....+++-.", ".+++-....", "--......."],
	"autumn": ["..+.+..", "+.+++..", ".+++++.", "..+--..", ".-....."],
	"snow": [".....+++", "..+++-..", "++......"],
	"swamp": [".++...+", "++++.+.", ".--..--"],
	"volcanic": ["--......", "..--..-.", "....--..", "....+-..", "......--"]
}

func _init() -> void:
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(ROOT))
	for biome in KITS:
		for i in 4:
			_paint(biome, i)
	for i in 2:
		_water(i)
	quit()

func _paint(biome: String, i: int) -> void:
	var colors: Array = KITS[biome]
	var base := Color(colors[i])
	var field := Image.create(48, 48, false, Image.FORMAT_RGB8)
	field.fill(base)
	var rng := RandomNumberGenerator.new()
	rng.seed = biome.hash() + i
	# Low-contrast broken fibers. No full tile outlines or single white points.
	for j in (20 if i < 2 else 8):
		var at := Vector2i(rng.randi_range(2, 39), rng.randi_range(2, 44))
		var length := rng.randi_range(2, 6) if biome in ["snow", "desert"] else rng.randi_range(1, 3)
		var tone := base.lerp(Color(colors[4 + j % 2]), 0.16)
		field.fill_rect(Rect2i(at, Vector2i(length, 1)), tone)
		if j % 3 == 0:
			field.set_pixelv(at + Vector2i(1, -1), tone)
	var name: String = biome + "_" + ["fairway_a", "fairway_b", "green_a", "green_b"][i]
	_save(field, name + "_quiet")
	if i >= 2: return
	var rows: Array = MARKS[biome]
	for y in rows.size():
		var row: String = rows[y]
		for x in row.length():
			if row[x] == ".": continue
			var ink := Color(colors[4 if row[x] == "+" else 5])
			field.set_pixel(12 + i * 16 + x, 27 - i * 14 + y, base.lerp(ink, 0.68))
	_save(field, name)

func _water(frame: int) -> void:
	var pool := Image.create(48, 48, false, Image.FORMAT_RGB8)
	pool.fill(Color("23678a"))
	for y in 48:
		for x in 48:
			var wave := sin(TAU * float(x) / 48.0) * 2.4
			var band := posmod(y + roundi(wave) + frame, 16)
			if band < 5: pool.set_pixel(x, y, Color("286f91"))
			if band == 0: pool.set_pixel(x, y, Color("327c98"))
	for at in [Vector2i(5, 9), Vector2i(27, 32)]:
		var p: Vector2i = at + Vector2i(frame * 2, 0)
		pool.fill_rect(Rect2i(p, Vector2i(7, 1)), Color("86d4d9"))
		pool.fill_rect(Rect2i(p + Vector2i(7, -1), Vector2i(4, 1)), Color("63bcca"))
		pool.fill_rect(Rect2i(p + Vector2i(3, 2), Vector2i(4, 1)), Color("388eab"))
	_save(pool, "water_a" if frame == 0 else "water_b")

func _save(tile: Image, name: String) -> void:
	if tile.save_png(ROOT + name + ".png") != OK:
		push_error("Cannot save " + name)
		quit(1)
