ActiveAdmin.register Brand do
	menu priority: 6
	permit_params :name, :company_id, :hyphenated_name

  # Filterable attributes on the index screen
  filter :name
  filter :company_id, as: :select, collection: Company.all.map{|x| [x.name, x.id]}, include_blank: true
	filter :created_at
	filter :updated_at

	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :name
			f.input :company_id, as: :select, collection: Company.all.map{|x| [x.name, x.id]}, include_blank: false
		end
		f.actions
	end

	show do
    attributes_table do
      row :name
      row "Company" do |brand|
				brand.company.name rescue ""
			end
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
		column :name
		column :company
		column :created_at
    column :updated_at
    actions
  end
end