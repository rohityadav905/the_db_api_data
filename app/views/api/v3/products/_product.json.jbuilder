if product.present?
		json.id            			           product.id
		json.name                          product.name
		json.description                   product.description
		json.popularity                    product.popularity
		json.release_date                  product.release_date
		json.revenue                       product.revenue
		json.product_type_ids              product.product_types.pluck(:id) rescue ""
		json.status                        product.status
		json.product_types do
			json.partial!  'api/v3/product_types/product_product_type', collection: product.product_types, as: :product_type
		end
		json.logo_path                    (product.product_logos.last.present? ? ("/" + product.product_logos.last.logo_file_name) : "") rescue " "
end