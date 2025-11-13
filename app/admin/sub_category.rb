ActiveAdmin.register SubCategory do
	menu priority: 11
	permit_params :name, :category_id, :hyphenated_name

  # Filterable attributes on the index screen
  filter :name
  filter :hyphenated_name
  filter :category_id, as: :select, collection: Category.all.map{|x| [x.name, x.id]}, include_blank: true
	filter :created_at
	filter :updated_at

	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :name
			f.input :category_id, as: :select, collection: Category.all.map{|x| [x.name, x.id]}, include_blank: false
		end
		f.actions
	end

	show do
    attributes_table do
      row :name
      row :hyphenated_name
      row :category
			row :created_at
  		row :updated_at
    end
    active_admin_comments
  end

  # Customize columns displayed on the index screen in the table
  index do
  	selectable_column
		id_column
		column :name
		column :category
		column :created_at
    column :updated_at
    actions
  end
end