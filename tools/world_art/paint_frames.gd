extends SceneTree
## Offline nine-slice painter. Keep all relief inside the ten-pixel margins.
const FRAMES := {
	"panel": ["152535de", "789797"],
	"card": ["162330ee", "cca368"],
	"hover": ["24394af5", "ffcf43"],
	"pressed": ["13212efd", "dba153"],
	"primary": ["543820f5", "ffcf43"],
	"disabled": ["1a2330ea", "717b81"],
	"focus": ["00000000", "ffec68"],
	"light": ["fff0d5f4", "8b593e"],
	"light_card": ["fff5dbf8", "905b36"],
	"benefit": ["163c36eb", "74c89e"],
	"curse": ["482437eb", "e07a6f"]
}

func _init() -> void:
	const ROOT := "res://assets/ui/panels/atelier/"
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(ROOT))
	for key in FRAMES:
		var colors: Array = FRAMES[key]
		var body := Color(colors[0])
		var trim := Color(colors[1])
		var frame := Image.create(40, 40, false, Image.FORMAT_RGBA8)
		for y in 40:
			for x in 40:
				var u := mini(x, 39 - x)
				var v := mini(y, 39 - y)
				var inset := mini(u, v)
				var corner := u + v
				if corner < 6: continue
				var ink := body
				if inset < 2 or corner < 9:
					ink = Color("101420")
				elif inset < 5 or corner < 13:
					ink = trim if x == u and u <= v or y == v and v <= u else trim.darkened(0.33)
				elif inset == 5:
					ink = Color("151824")
				elif y == 6:
					ink = body.lightened(0.10)
				if u in [5, 6, 7] and v in [5, 6, 7]:
					ink = trim.lightened(0.5) if u == 6 and v == 6 else trim
				frame.set_pixel(x, y, ink)
		if frame.save_png(ROOT + key + ".png") != OK:
			quit(1)
			return
	quit()
