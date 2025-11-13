ActiveAdmin.register Product do
	menu priority: 8
	permit_params :popularity, :release_date, :revenue, :status, :distributor_id, :description, :name, :brand_id, :hyphenated_name, :group_id

	scope "All",       :all, default: true
  scope "Draft",     :product_status_draft
  scope "Submitted", :product_status_submitted
  scope "Approved",  :product_status_approved

  collection_action :delete_logo_image,  method: :get

  # Product CSV
  collection_action :import_product_csv, method: [:get]
  collection_action :import_products_data_csv, method: [:post]

  # Filterable attributes on the index screen
	filter :name
	filter :hyphenated_name
	filter :brand_id, as: :select, collection: Brand.all.map{|x| [x.name, x.id]}, include_blank: true rescue ""
	filter :group_id, as: :select, collection: Group.all.map{|x| [x.code, x.id]}, include_blank: true rescue ""
	filter :status, as: :select, collection: Product::PRODUCT_STATUS
	filter :description
	filter :popularity
	filter :release_date
	filter :revenue
	filter :sub_category_type
	filter :created_at
	filter :updated_at


	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :distributor_id, as: :select, collection: User.all.distributor_users.map{|x| [x.email, x.id]}, include_blank: false
			f.input :brand_id, as: :select, collection: Brand.all.map{|x| [x.name, x.id]}, include_blank: false rescue ""
			f.input :group_id, as: :select, collection: Group.all.map{|x| [x.code, x.id]}, include_blank: false rescue ""
			f.input :name
			f.input :description
			# f.input :sub_category_type
			f.input :popularity
			f.input :release_date, as: :datepicker
			f.input :revenue
			f.input :status, as: :select, collection: Product::PRODUCT_STATUS, include_blank: false, required: true
			# f.input :product_type_ids, as: :check_boxes, collection: ProductType.all.map{|x| [x.name, x.id]}
			f.input :category_ids, as: :radio, collection: Category.all.map{|x| [x.name, x.id]}, required: true
			f.input :sub_category_ids, as: :check_boxes, collection: SubCategory.all.map{|x| [x.name, x.id]}, required: true
			f.input :logo_images, as: :file, input_html: { multiple: true}
		end
		f.actions
	end

	show do
    attributes_table do
    	row :distributor
      row :name
      row :hyphenated_name
			row :description
			row "Product Type" do |product|
				product.product_types.each do |product_type|
					(link_to (product_type.name || "N/A"), admin_product_types_path(q: { name_equals: product_type.name }),target: "_blank", style: "text-decoration: none; color: #4d3d37;") rescue "Not Found"
				end
			end
			row :popularity
			row :release_date
			row :revenue
			row :sub_category_type
			row :created_at
  		row :updated_at
  		row "Logo Images" do |product|
				if product.product_logos.present?
					product.product_logos.each do |image|
						div class: "profile_image" do
				      image_tag ((image.logo.url.present? ? image.logo.url : "/assets/no_image.png") rescue "")
				    end
				    div class: "delete_image" do
			      	(link_to "Delete", delete_logo_image_admin_products_path(id: image.id, action_name: "show", product_id: product.id ), class: "delete_btn") rescue "Not Found"
				    end
					end
				end
			end

			row "Company" do |product|
				product.brand.company.name rescue ""
			end

			row "Brand" do |product|
				product.brand.name rescue ""
			end

			row "Group" do |product|
				product.group.code rescue ""
			end

			row "Category" do |product|
				if product.categories.present?
					product.categories.each do |category|
						category.name rescue ""
					end
				end
			end

			row "Sub Category" do |product|
				if product.categories.present?
					product.categories.each do |category|
						if category.sub_categories.present?
							category.sub_categories.each do |sub_category|
								sub_category.name rescue ""
							end
						end
					end
				end
			end

			# row "Variant" do |variant|
			# 	if product.variants.present?
			# 		product.variants.each do |variant|
			# 			variant.name rescue ""
			# 		end
			# 	end
			# end
    end
    active_admin_comments
  end

  # Customize columns displayed on the index screen in the table
  index do
  	selectable_column
		id_column
		column :name
		column "Company" do |product|
			product.brand.company.name rescue ""
		end
		column :brand
		column "Group" do |product|
			product.group.code rescue ""
		end
		column "Categories" do |product|
      categories = product.categories
      div class: "company_brand_info", style: "width:220px !important;" do
        div class: "weekly_brand_week" do
        	categories.each do |category|
	          # div class: "week_date", style: "width:40%;" do
	          #   "OS"
	          # end
	          div class: "week_brands", style: "width:100%;" do
	            (category.name.present? ? category.name : '') rescue "N/A"
	          end
	          div
	        end
        end
      end
    end
    column "Sub Category" do |product|
			if product.categories.present?
				product.categories.each do |category|
					if category.sub_categories.present?
						div class: "company_brand_info", style: "width:220px !important;" do
      				div class: "weekly_brand_week" do
								category.sub_categories.each do |sub_category|
									div class: "week_brands", style: "width:100%;" do
										sub_category.name rescue ""
									end
          				div
          			end
							end
      			end
					end
				end
				nil
			end
		end
		column "Sub Category Types" do |product|
			if product.categories.present?
				product.categories.each do |category|
					if category.sub_categories.present?
						category.sub_categories.each do |sub_category|
							div class: "team_info_scroll" do
						  	sub_category.sub_category_types.each do |sub_category_type|
						      div class: "team_information team_challenge" do
						        div class: "team_data_head" do
						          div class: "heading" do
						            "Options Details"
						          end
						        end
						        div class: "name" do
						          div class: "heading" do
						            "Type:"
						          end
						          div class: "info" do
						            (sub_category_type.type_id) rescue "N/A"
						          end
						        end

						        div class: "name" do
						          div class: "heading" do
						            "Nicotine Type:"
						          end
						          div class: "info" do
						            sub_category_type.nicotine_type rescue "N/A"
						          end
						        end

						        div class: "team_type" do
						          div class: "heading" do
						            "Mix:"
						          end
						          div class: "info" do
						            sub_category_type.mix rescue "N/A"
						          end
						        end
						        div class: "total_members" do
						          div class: "heading" do
						            "Common Name:"
						          end
						          div class: "info" do
						            sub_category_type.common_name rescue "N/A"
						          end
						        end
						        div class: "total_points" do
						          div class: "heading" do
						            "Battery Style:"
						          end
						          div class: "info" do
						            sub_category_type.battery_style rescue "N/A"
						          end
						        end
						      end
						      nil
						  	end
						  end
						end
					end
				end
				nil
			end
		end
		column "Sub Category Options" do |product|
			if product.categories.present?
				product.categories.each do |category|
					if category.sub_categories.present?
						category.sub_categories.each do |sub_category|
							div class: "team_info_scroll" do
						  	sub_category.sub_category_options.each do |sub_category_option|
						      div class: "team_information team_challenge" do
						        div class: "team_data_head" do
						          div class: "heading" do
						            "Options Details"
						          end
						        end
						        div class: "name" do
						          div class: "heading" do
						            "Group:"
						          end
						          div class: "info" do
						            (link_to sub_category_option.group.code, admin_groups_path(q: {id_equals: sub_category_option.group.id}), target: "_blank") rescue 'N/A'
						          end
						        end

						        div class: "name" do
						          div class: "heading" do
						            "SKU:"
						          end
						          div class: "info" do
						            sub_category_option.sku rescue "N/A"
						          end
						        end

						        div class: "team_type" do
						          div class: "heading" do
						            "Variant Name:"
						          end
						          div class: "info" do
						            sub_category_option.variant_name rescue "N/A"
						          end
						        end
						        div class: "total_members" do
						          div class: "heading" do
						            "MSRP:"
						          end
						          div class: "info" do
						            sub_category_option.msrp rescue "N/A"
						          end
						        end
						        div class: "total_points" do
						          div class: "heading" do
						            "Nicotine Additivie:"
						          end
						          div class: "info" do
						            sub_category_option.nicotine_additivie rescue "N/A"
						          end
						        end
						        
						        div class: "challenge_points" do
						          div class: "heading" do
						            "Puff Count:"
						          end
						          div class: "info" do
						            sub_category_option.puff_count rescue "N/A"
						          end
						        end
						        div class: "challenge_kms" do
						          div class: "heading" do
						            "E Juice Capacity:"
						          end
						          div class: "info" do
						            sub_category_option.e_juice_capacity rescue "N/A"
						          end
						        end
						        div class: "average_points" do
						          div class: "heading" do
						            "Battery Capacity:"
						          end
						          div class: "info" do
						            sub_category_option.battery_capacity rescue "N/A"
						          end
						        end
						        div class: "average_kms" do
						          div class: "heading" do
						            "Liquid Capacity:"
						          end
						          div class: "info" do
						            sub_category_option.liquid_capacity rescue "N/A"
						          end
						        end

						        div class: "average_points" do
						          div class: "heading" do
						            "Vendor ID:"
						          end
						          div class: "info" do
						            sub_category_option.vendor_id rescue "N/A"
						          end
						        end
						        div class: "average_kms" do
						          div class: "heading" do
						            "Merchant ID:"
						          end
						          div class: "info" do
						            sub_category_option.merchant_id rescue "N/A"
						          end
						        end
						      end
						  	end
						  end
						end
					end
				end
				nil
			end
		end
		column :status
		column :distributor
		column :created_at
    column :updated_at
    actions
  end

  controller do
  	def delete_logo_image
			ProductLogo.find(params.require(:id)).destroy
			if (params[:action_name] == "show")
				redirect_to admin_product_path(params[:product_id])
			else
				redirect_to admin_products_path
			end
		end

  	def create
	    super
	    if params[:product][:product_type_ids].present?
		    params[:product][:product_type_ids].each do |product_type_id|
	    		if product_type_id.present?
	    			@product.product_product_types.find_or_create_by(product_type_id: product_type_id)
	    		end
	    	end
	    end
    	category_id = params[:product][:category_ids]
    	if category_id.present?
  			category = Category.find_by_id(category_id)
  			product_category = @product.product_categories.find_or_create_by(category_id: category.id)
    	end
    	if params[:product][:logo_images].present?
      	params[:product][:logo_images].each do |image|
      		if image.present?
      			@product.product_logos.create(logo: image) rescue ""
      		end
      	end
      end
	  end

		def update
			super do |success, failure| 
				@product.product_types.destroy_all
				if params[:product][:product_type_ids].present?
					params[:product][:product_type_ids].each do |product_type_id|
						if product_type_id.present?
							@product.product_product_types.find_or_create_by(product_type_id: product_type_id)
						end
					end
				end
				category_id = params[:product][:category_ids]
	    	if category_id.present?
	    		@product.product_categories.destroy_all
	  			category = Category.find_by_id(category_id)
	  			product_category = @product.product_categories.find_or_create_by(category_id: category.id)
	    	end
				if params[:product][:logo_images].present?
			  	params[:product][:logo_images].each do |image|
			  		if image.present?
			  			@product.product_logos.create(logo: image) rescue ""
			  		end
			  	end
			  end

			  failure.html { render :edit }
			end
		end

		def import_products_data_csv
			require 'roo'
			begin
				file = params.require(:products_csv)
				extension = File.extname(file.original_filename)
				raise "Unknown file type: #{file.original_filename}" unless [".ods", ".xls", ".xlsx", ".csv"].include?(extension)
				sheet = Roo::Spreadsheet.open(file)
				header = sheet.row(1)
				(2..sheet.last_row).each do |row|
					begin
						data = sheet.row(row)
						company = Company.find_or_create_by(name: data[0]) if (header[0] == "Company")
						brand   = company.brands.find_or_create_by(name: data[1]) if (header[1] == "Brand")
						group   = Group.find_or_create_by(code: data[2]) if (header[2] == "Group")
						product  =  brand.products.find_or_create_by(name: data[3], description: data[6], group_id: group.id) if ( (header[3] == "Product") )
						category = Category.find_or_create_by(name: data[4]) if (header[4] == "Category")
						product_category = product.product_categories.find_or_create_by(category_id: category.id)

						sub_category = category.sub_categories.find_or_create_by(name: data[5])  if (header[5] == "SubCategory")

						puts "Company - #{company.name}"
						puts "Brand - #{brand.name}"
						puts "Group - #{group.code}"
						puts "Product - #{product.name}"
						puts "Category - #{category.name}"
						puts "SubCategory - #{sub_category.name}"
					rescue => e
						puts e.message
					end
				end
			rescue => e
				flash[:error] = e.message
			end
			flash[:notice] = "Product CSV uploaded successfully."
			redirect_to import_product_csv_admin_products_path
		end
  end
	
  action_item :edit do
    link_to 'Import Product CSV', import_product_csv_admin_products_path
  end
end