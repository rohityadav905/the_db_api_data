ActiveAdmin.register Category do
	menu priority: 9
	permit_params :name

  # Filterable attributes on the index screen
  filter :name
	filter :created_at
	filter :updated_at

	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :name
		end
		f.actions
	end

	show do
    attributes_table do
      row :name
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
		column "Sub Category" do |category|
			if category.sub_categories.present?
				div class: "company_brand_info", style: "width:220px !important;" do
  				div class: "weekly_brand_week" do
						category.sub_categories.each do |sub_category|
							div class: "week_brands", style: "width:100%;" do
								sub_category.name rescue ""
							end
      				div
      			end
					end
  			end
			end
			nil
		end

		column "Sub Category Types" do |category|
			category.sub_categories.each do |sub_category|
				div class: "team_info_scroll" do
			  	sub_category.sub_category_types.each do |sub_category_type|
			      div class: "team_information team_challenge" do
			        div class: "team_data_head" do
			          div class: "heading" do
			            "Options Details"
			          end
			        end
			        div class: "name" do
			          div class: "heading" do
			            "Type:"
			          end
			          div class: "info" do
			            (sub_category_type.type_id) rescue "N/A"
			          end
			        end

			        div class: "name" do
			          div class: "heading" do
			            "Nicotine Type:"
			          end
			          div class: "info" do
			            sub_category_type.nicotine_type rescue "N/A"
			          end
			        end

			        div class: "team_type" do
			          div class: "heading" do
			            "Mix:"
			          end
			          div class: "info" do
			            sub_category_type.mix rescue "N/A"
			          end
			        end
			        div class: "total_members" do
			          div class: "heading" do
			            "Common Name:"
			          end
			          div class: "info" do
			            sub_category_type.common_name rescue "N/A"
			          end
			        end
			        div class: "total_points" do
			          div class: "heading" do
			            "Battery Style:"
			          end
			          div class: "info" do
			            sub_category_type.battery_style rescue "N/A"
			          end
			        end
			      end
			  	end
			  end
			end
			nil
		end

		column "Sub Category Options" do |category|
			category.sub_categories.each do |sub_category|
				div class: "team_info_scroll" do
			  	sub_category.sub_category_options.each do |sub_category_option|
			      div class: "team_information team_challenge" do
			        div class: "team_data_head" do
			          div class: "heading" do
			            "Options Details"
			          end
			        end
			        div class: "name" do
			          div class: "heading" do
			            "Group:"
			          end
			          div class: "info" do
			            (link_to sub_category_option.group.code, admin_groups_path(q: {id_equals: sub_category_option.group.id}), target: "_blank") rescue 'N/A'
			          end
			        end

			        div class: "name" do
			          div class: "heading" do
			            "SKU:"
			          end
			          div class: "info" do
			            sub_category_option.sku rescue "N/A"
			          end
			        end

			        div class: "team_type" do
			          div class: "heading" do
			            "Variant Name:"
			          end
			          div class: "info" do
			            sub_category_option.variant_name rescue "N/A"
			          end
			        end
			        div class: "total_members" do
			          div class: "heading" do
			            "MSRP:"
			          end
			          div class: "info" do
			            sub_category_option.msrp rescue "N/A"
			          end
			        end
			        div class: "total_points" do
			          div class: "heading" do
			            "Nicotine Additivie:"
			          end
			          div class: "info" do
			            sub_category_option.nicotine_additivie rescue "N/A"
			          end
			        end
			        
			        div class: "challenge_points" do
			          div class: "heading" do
			            "Puff Count:"
			          end
			          div class: "info" do
			            sub_category_option.puff_count rescue "N/A"
			          end
			        end
			        div class: "challenge_kms" do
			          div class: "heading" do
			            "E Juice Capacity:"
			          end
			          div class: "info" do
			            sub_category_option.e_juice_capacity rescue "N/A"
			          end
			        end
			        div class: "average_points" do
			          div class: "heading" do
			            "Battery Capacity:"
			          end
			          div class: "info" do
			            sub_category_option.battery_capacity rescue "N/A"
			          end
			        end
			        div class: "average_kms" do
			          div class: "heading" do
			            "Liquid Capacity:"
			          end
			          div class: "info" do
			            sub_category_option.liquid_capacity rescue "N/A"
			          end
			        end

			        div class: "average_points" do
			          div class: "heading" do
			            "Vendor ID:"
			          end
			          div class: "info" do
			            sub_category_option.vendor_id rescue "N/A"
			          end
			        end
			        div class: "average_kms" do
			          div class: "heading" do
			            "Merchant ID:"
			          end
			          div class: "info" do
			            sub_category_option.merchant_id rescue "N/A"
			          end
			        end
			      end
			  	end
			  end
			end
			nil
		end
		column :created_at
    column :updated_at
    actions
  end
end