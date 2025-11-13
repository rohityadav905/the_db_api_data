if @product.present?
	json.partial!    'api/v3/products/product', product: @product
end
