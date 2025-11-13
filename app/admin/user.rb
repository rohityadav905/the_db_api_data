ActiveAdmin.register User do
	menu priority: 3
	permit_params :email, :user_role, :first_name, :last_name, :phone_number, :address_1, :address_2, :city, :state, :zipcode, :country, :application_type_of_use, :application_name, :application_url, :application_summary, :password, :user_role

	# Filterable attributes on the index screen
  scope :all, default: true
	scope :publisher_users
	scope :distributor_users

  filter :email
  filter :user_role
	filter :first_name
	filter :last_name
	filter :phone_number
	filter :address_1
	filter :address_2
	filter :city
	filter :state
	filter :zipcode
	filter :country
	filter :application_type_of_use
	filter :application_name
	filter :application_url
	filter :application_summary
	filter :created_at
	filter :updated_at


	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :email
			f.input :user_role, collection: User::USER_ROLES.map(&:reverse), include_blank: false
			f.input :password
			f.input :first_name
			f.input :last_name
			f.input :phone_number
			f.input :address_1
			f.input :address_2
			f.input :city
			f.input :state
			f.input :zipcode
			f.input :country
			f.input :application_type_of_use
			f.input :application_name
			f.input :application_url
			f.input :application_summary
		end
		f.actions
	end

	show do
    attributes_table do
      row :email
      row 'User Role' do |user|
	  		user.user_role_status
	  	end
      row :api_key
			row :first_name
			row :last_name
			row :phone_number
			row :address_1
			row :address_2
			row :city
			row :state
			row :zipcode
			row :country
			row :application_type_of_use
			row :application_name
			row :application_url
			row :application_summary
			row :created_at
  		row :updated_at
    end
    active_admin_comments
  end

  # Customize columns displayed on the index screen in the table
  index do
  	selectable_column
		id_column
		column :email
		column 'User Role' do |user|
  		user.user_role_status
  	end
		column :api_key
		column :first_name
		column :last_name
		column :phone_number
		column :address_1
		column :address_2
		column :city
		column :state
		column :zipcode
		column :country
		column :application_type_of_use
		column :application_name
		column :application_url
		column :application_summary
		column :created_at
    column :updated_at
    actions
  end
end