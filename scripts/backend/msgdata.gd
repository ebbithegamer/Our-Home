extends HBoxContainer

func set_data(acc: Account, msg: String):
	$NameBG/NameText.text = acc.Username + ": "
	$MsgBG/MsgText.text = msg
	
