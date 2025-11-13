ActiveAdmin.register Company do
	menu priority: 5

	permit_params :name, :hyphenated_name

  # Filterable attributes on the index screen
  filter :name
	filter :created_at
	filter :updated_at

	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :name
		end
		f.actions
	end

	show do
    attributes_table do
      row :name
      row :hyphenated_name
			row :created_at
  		row :updated_at
    end
    active_admin_comments
  end

  # Customize columns displayed on the index screen in the table
  index do
  	selectable_column
		id_column
		column "Company Name" do |company|
			company.name
		end
		column "Brands" do |company|
      brands = company.brands
      div class: "company_brand_info", style: "width:220px !important;" do
        div class: "weekly_brand_week" do
        	brands.each do |brand|
	          # div class: "week_date", style: "width:40%;" do
	          #   "OS"
	          # end
	          div class: "week_brands", style: "width:100%;" do
	            (brand.name.present? ? brand.name : '') rescue "N/A"
	          end
	          div
	        end
        end
      end
    end
		column :created_at
    column :updated_at
    actions
  end
end