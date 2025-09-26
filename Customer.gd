class_name Customer extends Node2D

var order: ItemResource
var table: Table 
func _process(delta: float) -> void:
	$AngerBar.value= $Timer.time_left
func order_food() -> void: 
	order= Table.menu.pick_random()
	$Message.show()
	%Order.texture= order.texture
	$Timer.start()

func start_anger_level() -> void:
	pass
	

func eat() -> void:
	table.clear_table()
	$Message.hide()
	await get_tree().create_timer(1.0).timeout
	leave()

func leave() -> void:
	$Message.hide()
	var tween: Tween= create_tween()
	tween.tween_property(self,"position",table.position + Vector2(500,0), 1)
	tween.tween_callback(table.request_next_customer)
	tween.tween_callback(queue_free)


func enter(table:Table) -> void:
	position= table.position + Vector2(500,0)
	$Message.hide()
	$Timer.timeout.connect(leave)
	var tween: Tween= create_tween()
	tween.tween_property(self,"position",table.position + Vector2(16,0), 1)
	tween.tween_callback(order_food)
	table.item_placed.connect(on_item_placed)
	self.table =table
	
func on_item_placed(item: ItemResource) -> void:
	if item == order: 
		eat()
	
	
