json.status         true
json.message        (@message ? @message : "")

json.product_types do
	if @product_types.present?
		json.partial!  'api/v3/product_types/product_type', collection: @product_types, as: :product_type
	end
end	
