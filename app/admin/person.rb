ActiveAdmin.register Person do
	menu priority: 15
	permit_params :birthday, :known_for_department, :deathday, :name, :also_known_as, :gender, :biography, :popularity, :place_of_birth, :profile, :adult, :homepage

  # Filterable attributes on the index screen
  filter :birthday
	filter :known_for_department
	filter :deathday
	filter :name
	filter :also_known_as
	filter :gender
	filter :biography
	filter :popularity
	filter :place_of_birth
	filter :adult
	filter :homepage
	filter :created_at
	filter :updated_at

	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :birthday, as: :datepicker
			f.input :known_for_department
			f.input :deathday, as: :datepicker
			f.input :name
		  f.input :also_known_as
			f.input :gender
			f.input :biography
			f.input :popularity
			f.input :place_of_birth
			f.input :adult
			f.input :popularity
			f.input :profile , as: :file
		end
		f.actions
	end

	show do
    attributes_table do
      row :birthday
			row :known_for_department
			row :deathday
			row :name
			row :also_known_as
			row :gender
			row :biography
			row :popularity
			row :place_of_birth
			row :adult
			row :popularity
			row "Profile" do |person|
				div class: "profile_image" do
		      image_tag ((person.profile.url.present? ? person.profile.url : "/assets/no_image.png") rescue "")
		    end
			end
			row :created_at
  		row :updated_at
    end
    active_admin_comments
  end

  # Customize columns displayed on the index screen in the table
  index do
  	selectable_column
		id_column
		column :birthday
		column :known_for_department
		column :deathday
		column :name
		column :also_known_as
		column :gender
		column :biography
		column :popularity
		column :place_of_birth
		column :adult
		column :popularity
		column :created_at
    column :updated_at
    actions
  end
end