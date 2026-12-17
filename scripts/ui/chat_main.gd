@tool
extends Control
const messsage_scene = preload("res://scenes/ui/message.tscn")
@export var cur_acc: Account
@export var chat_size: float :
	set(value): 
		if value > 0:
			print("size: ", value)
			$MarginContainer.scale = Vector2(value, value)

func send_message(acc, msg):
	print_debug(acc, msg)
	if acc && !msg.is_empty():
		$MarginContainer/LineEdit.text = ""
		var display_msg = messsage_scene.instantiate()
		display_msg.set_data(acc, msg)
		
		$MarginContainer/ScrollContainer/VBoxContainer.add_child(display_msg)

func _on_line_edit_text_submitted(new_text: String) -> void:
	send_message(cur_acc, new_text)
