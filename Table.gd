class_name Table extends CounterTop
signal customer_requested(table:Table)


static var menu: Array[ItemResource]= [
	load("res://src/items/FruitSalad.tres"),
	load("res://src/items/SPAGHETTIEEEEEEEE.tres"),
	load("res://src/items/Dumpling&Sauce.tres")
]
func _ready() -> void:
	can_craft = false
	await get_tree().process_frame
	request_next_customer()


func request_next_customer() -> void:
	customer_requested.emit(self)
