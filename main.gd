extends Node2D

var synth: AudioPluginHostInstance
var tuning_param_index: int = 0
var volume_param_index: int = 1


func _ready():
	AudioPluginHostServer.plugin_ready.connect(_on_plugin_ready)


func _update_tuning(value: float):
	if synth != null and tuning_param_index >= 0:
		synth.set_input_parameter(tuning_param_index, value)


func _update_volume(value: float):
	if synth != null and volume_param_index >= 0:
		synth.set_input_parameter(volume_param_index, value)


func _on_plugin_ready(instance_name: String):
	synth = AudioPluginHostServer.get_instance(instance_name)
	if synth == null:
		return

	var params := synth.get_input_parameters()
	tuning_param_index = -1
	volume_param_index = -1
	for i in range(params.size()):
		var p: AudioPluginHostParameter = params[i]
		if p.symbol == "tuning":
			tuning_param_index = i
		elif p.symbol == "volume":
			volume_param_index = i

	_update_volume(0.0)
	_update_tuning(0.0)

	synth.note_on(0, 0, 64, 100)

	var tween = get_tree().create_tween()
	tween.parallel().tween_method(_update_volume, 0.0, -24.0, 4.0)
	tween.parallel().tween_method(_update_tuning, 0.0, 200.0, 4.0)

	await get_tree().create_timer(4.0).timeout

	synth.note_off(0, 0, 64)

	await get_tree().create_timer(1.0).timeout
	_update_volume(0.0)
	_update_tuning(0.0)

	synth.note_on(0, 0, 60, 100)

	await get_tree().create_timer(0.2).timeout

	synth.note_on(0, 0, 64, 100)

	await get_tree().create_timer(0.2).timeout

	synth.note_on(0, 0, 67, 100)

	await get_tree().create_timer(2.0).timeout

	synth.note_off(0, 0, 60)
	synth.note_off(0, 0, 64)
	synth.note_off(0, 0, 67)
