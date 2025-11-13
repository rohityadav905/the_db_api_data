ActiveAdmin.register ProductType do
	menu priority: 14
	permit_params :product_type_id, :name

  # Filterable attributes on the index screen
  filter :product_type_id
	filter :name
	filter :created_at
	filter :updated_at

  # Customize columns displayed on the index screen in the table
  index do
  	selectable_column
		id_column
    column :product_type
		column :name
		column :created_at
    column :updated_at
    actions
  end
end