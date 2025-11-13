ActiveAdmin.register Group do
	menu priority: 7
	permit_params :code

  # Filterable attributes on the index screen
  filter :code
	filter :created_at
	filter :updated_at

	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :code
		end
		f.actions
	end

	show do
    attributes_table do
      row :code
			row :created_at
  		row :updated_at
    end
    active_admin_comments
  end

  # Customize columns displayed on the index screen in the table
  index do
  	selectable_column
		id_column
		column :code
		column :created_at
    column :updated_at
    actions
  end
end