class HomesController < ApplicationController
	skip_before_action :verify_authenticity_token, only: [:search_sub_cat_option_by_flavor]
	
	def index
		@products = Product.search_product(params[:product_search]).page(params[:page]).per(3)
	end

	def contact_us
		
	end

	def testimonials
		
	end

	def pricing_plan
		
	end

	def product_detail
		product_hyphenated_name = params.require(:product_hyphenated_name)
		@product = Product.where(hyphenated_name: product_hyphenated_name).first
	end

	def brand_detail
		brand_hyphenated_name = params.require(:brand_hyphenated_name)
		@brand = Brand.where(hyphenated_name: brand_hyphenated_name).first
		@products = @brand.products.page(params[:page]).per(5)
	end

	def company_detail
		company_hyphenated_name = params.require(:company_hyphenated_name)
		@company = Company.where(hyphenated_name: company_hyphenated_name).first
		@brands = @company.brands.page(params[:page]).per(5)
	end

	def sub_category_products
		@view = (params[:view].present? ? params[:view] : "normal")
		@sub_category = SubCategory.where(hyphenated_name: params[:sub_category_hyphenated_name]).last
		@category = @sub_category.category
		@products = @category.products.page(params[:page]).per(15)
	end

	def search_sub_cat_option_by_flavor
		product_id = params.require(:product_id)
		sub_category_id = params.require(:sub_category_id)
		category_id = params.require(:category_id)
		variant_name = params.require(:variant_name)
		nicotine_level = params.require(:nicotine_level)
		@sub_category = SubCategory.find_by_id(sub_category_id)
		@sub_category_options = @sub_category.sub_category_options.where(variant_name: variant_name, nicotine_level: nicotine_level)
	end

	def google_search
		@products = Product.search_product(params[:search])
		@brands   = Brand.search_brand(params[:search])
		@companies = Company.search_company(params[:search])
	end

	def subscription_request
		begin
			user_email =  params.require(:email)
			UserMailer.sent_subscription_request_to_owner(user_email).deliver_now
		rescue => e
			Rails.logger.info e.message
		end
	end
end