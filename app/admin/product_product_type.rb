ActiveAdmin.register ProductProductType do

	permit_params :product_id, :product_type_id

  # Filterable attributes on the index screen
  filter :product_id
	filter :product_type_id
	filter :created_at
	filter :updated_at


	form html: { multipart: true }  do |f|
		f.inputs do
	    f.input :product_id, as: :select, collection: Product.all.map{|x| [x.name, x.id]}, include_blank: false
	    f.input :product_type_id, as: :select, collection: ProductType.all.map{|x| [x.name, x.id]}, include_blank: false
	  end
		f.actions
	end

  # Customize columns displayed on the index screen in the table
  index do
  	selectable_column
		id_column
    column :product
		column :product_type
		column :created_at
    column :updated_at
    actions
  end
end