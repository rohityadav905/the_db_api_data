if product_logo.present?
		json.id            			           product_logo.id
		json.product_id                    product_logo.product_id
		json.logo_path                     ("/" + product_logo.logo_file_name) rescue " "
		json.logo_path_content_type        product_logo.logo.content_type
		json.created_at                    product_logo.created_at
		json.updated_at                    product_logo.updated_at
end