class_name logicTable
extends Node

@export var criteria: Array[String]
var logic_table: Array[Array]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for criterion in criteria:
		var terms = criterion.split("+")
		print(terms)
		for term in terms:
			var products = term.split(",")
			print(products)
			var is_term_true: bool = true
			for product in products:
				if !evaluate_product(product):
					is_term_true = false
					break

func evaluate_product(product: String) -> bool:
	if (product.contains())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
