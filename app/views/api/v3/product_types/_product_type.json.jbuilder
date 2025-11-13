if product_type.present?
		json.id            			           product_type.id
		json.name                          product_type.name
		json.genre_id                      product_type.genre_id
		# json.created_at                    product_type.created_at
		# json.updated_at                    product_type.updated_at
end

json.products do
	if  product_type.products.present?
		json.partial!  'api/v3/products/product', collection: product_type.products, as: :product
	end
end