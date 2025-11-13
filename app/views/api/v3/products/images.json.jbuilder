json.id                     @product.id

json.logos do
	if  @product.product_logos.present?
		json.partial!  'api/v3/product_logos/product_logo', collection: @product.product_logos, as: :product_logo
	end
end