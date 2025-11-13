ActiveAdmin.register ProductCategory do
	menu priority: 10
	permit_params :product_id, :category_id

  # Filterable attributes on the index screen
  filter :product_id
	filter :category_id
	filter :created_at
	filter :updated_at

	form html: { multipart: true }  do |f|
		f.inputs do
	    f.input :product_id, as: :select, collection: Product.all.map{|x| [x.name, x.id]}, include_blank: false
	    f.input :category_id, as: :select, collection: Category.all.map{|x| [x.name, x.id]}, include_blank: false
	  end
		f.actions
	end

	show do
    attributes_table do
      row :product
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
    column :product
		column :category
		column :created_at
    column :updated_at
    actions
  end
end