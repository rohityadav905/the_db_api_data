ActiveAdmin.register SubCategoryOption do
	menu priority: 13
	permit_params :nicotine_additivie, :puff_count, :e_juice_capacity, :nicotine_level, :battery_capacity,  :variant_name, :sku, :option_type, :sub_category_id, :bottle_size, :liquid_capacity, :vendor_id, :merchant_id, :sub_category_type_id, :group_id, :msrp

	# Sub Category Options CSV
  collection_action :import_sub_category_option_csv, method: [:get]
  collection_action :import_sub_category_options_data_csv, method: [:post]

  # Filterable attributes on the index screen
  filter :variant_name
  filter :sub_category_id, as: :select, collection: SubCategory.all.map{|x| [x.name, x.id]}, include_blank: true
	filter :created_at
	filter :updated_at

	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :variant_name
			f.input :sub_category_id, as: :select, collection: SubCategory.all.map{|x| [x.name, x.id]}, include_blank: false
		end
		f.actions
	end

	show do
    attributes_table do
    	row :sub_category
    	row :sub_category_type
      row :group
      row :sku
      row :variant_name
      row :msrp
      row :nicotine_additivie
      row :puff_count
      row :e_juice_capacity
      row :nicotine_level
      row :battery_capacity
      row :liquid_capacity
      row :vendor_id
      row :merchant_id
			row :created_at
  		row :updated_at
    end
    active_admin_comments
  end

  # Customize columns displayed on the index screen in the table
  index do
  	selectable_column
		id_column
		column :sub_category
		column :sub_category_type
    column :group
    column :sku
		column :variant_name
		column :msrp
		column :nicotine_additivie
    column :puff_count
    column :e_juice_capacity
    column :nicotine_level
    column :battery_capacity
    column :liquid_capacity
    column :vendor_id
    column :merchant_id
		column :created_at
    column :updated_at
    actions
  end

  controller do
  	def import_sub_category_options_data_csv
			require 'roo'
			begin
				file = params.require(:sub_category_options_csv)
				extension = File.extname(file.original_filename)
				raise "Unknown file type: #{file.original_filename}" unless [".ods", ".xls", ".xlsx", ".csv"].include?(extension)
				sheet = Roo::Spreadsheet.open(file)
				header = sheet.row(1)
				(2..sheet.last_row).each do |row|
					begin
						data = sheet.row(row)
						sub_category         =  SubCategory.find_by_name(data[0]) if (header[0] == "SubCategory")
						sub_category_type    =  SubCategoryType.find_by_type_id(data[1]) if (header[1] == "SubCategoryTypeId")
						group                =  Group.find_by_code(data[2]) if (header[2] == "group-code")
						sub_category_option =  sub_category.sub_category_options.find_or_create_by(sku: data[3]) if (header[3] == "sku")
						# sub_category_option  =  sub_category.sub_category_options.find_or_create_by(sku: data[3], sub_category_type_id: sub_category_type.id, group_id: group.id, variant_name: data[4]) if (header[3] == "sku")
						sub_category_option.update(sub_category_type_id: sub_category_type.id, group_id: group.id, variant_name: data[4], vendor_id: data[5], merchant_id: data[6], nicotine_additivie: data[7], nicotine_level: data[8], puff_count: data[9], liquid_capacity: data[10], battery_capacity: data[11], bottle_size: data[12], msrp: data[13])
						puts "SubCategory - #{sub_category.name}"
						puts "SubCategoryType - #{sub_category_type.name}"
						puts "Group - #{group.code}"
					rescue => e
						puts e.message
					end
				end
			rescue => e
				flash[:error] = e.message
			end
			flash[:notice] = "Sub Category Options CSV Uploaded Successfully."
			redirect_to import_sub_category_option_csv_admin_sub_category_options_path
		end
	end

	action_item :edit do
    link_to 'Import Sub Category Option CSV', import_sub_category_option_csv_admin_sub_category_options_path
  end
end