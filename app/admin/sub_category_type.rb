ActiveAdmin.register SubCategoryType do
	menu priority: 12
	permit_params :sub_category_id, :type_id, :nicotine_type, :mix, :common_name,  :battery_style

	# Sub Category Types CSV
  collection_action :import_sub_category_type_csv, method: [:get]
  collection_action :import_sub_category_types_data_csv, method: [:post]

  # Filterable attributes on the index screen
  filter :common_name
  filter :sub_category_id, as: :select, collection: SubCategory.all.map{|x| [x.name, x.id]}, include_blank: true
	filter :created_at
	filter :updated_at

	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :type_id
			f.input :nicotine_type
			f.input :mix
			f.input :common_name
			f.input :battery_style
			f.input :sub_category_id, as: :select, collection: SubCategory.all.map{|x| [x.name, x.id]}, include_blank: false
		end
		f.actions
	end

	show do
    attributes_table do
    	row :sub_category
    	row :type_id
			row :nicotine_type
			row :mix
			row :common_name
			row :battery_style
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
  	column :type_id
		column :nicotine_type
		column :mix
		column :common_name
		column :battery_style
		column :created_at
    column :updated_at
    actions
  end

    controller do
  	def import_sub_category_types_data_csv
			require 'roo'
			begin
				file = params.require(:sub_category_types_csv)
				extension = File.extname(file.original_filename)
				raise "Unknown file type: #{file.original_filename}" unless [".ods", ".xls", ".xlsx", ".csv"].include?(extension)
				sheet = Roo::Spreadsheet.open(file)
				header = sheet.row(1)
				(2..sheet.last_row).each do |row|
					begin
						data = sheet.row(row)
						sub_category         =  SubCategory.find_by_name(data[0])
						sub_category_type =  sub_category.sub_category_types.find_or_create_by(type_id: data[1], nicotine_type: data[2], mix: data[3], common_name: data[4], battery_style: data[5])
						puts "SubCategory - #{sub_category.name}"
					rescue => e
						puts e.message
					end
				end
			rescue => e
				flash[:error] = e.message
			end
			flash[:notice] = "Sub Category Types CSV Uploaded Successfully."
			redirect_to import_sub_category_type_csv_admin_sub_category_types_path
		end
	end

	action_item :edit do
    link_to 'Import Sub Category Type CSV', import_sub_category_type_csv_admin_sub_category_types_path
  end
end