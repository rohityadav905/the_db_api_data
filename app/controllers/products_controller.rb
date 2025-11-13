class ProductsController < ApplicationController
	before_action :find_product, only: [:edit, :destroy, :show, :update]

	def index
		@products =  current_user.distributed_products
	end

	def new
		
	end

	def create
		@product = current_user.distributed_products.new(product_params)
		@product.save
		
		if params[:product_type_ids].present?
			params[:product_type_ids].each do |product_type_id|
    		if product_type_id.present?
    			@product.product_product_types.find_or_create_by(product_type_id: product_type_id)
    		end
    	end
		end 

		if params[:logo_images].present?
    	params[:logo_images].each do |image|
    		if image.present?
    			@product.product_logos.create(logo: image) rescue ""
    		end
    	end
    end

		redirect_to products_path
	end

  def edit
  	
  end

  def update
  	@product.update(product_params)
  	@product.product_types.destroy_all
		if params[:product_type_ids].present?
			params[:product_type_ids].each do |product_type_id|
    		if product_type_id.present?
    			@product.product_product_types.find_or_create_by(product_type_id: product_type_id)
    		end
    	end
		end 

		if params[:logo_images].present?
	  	params[:logo_images].each do |image|
	  		if image.present?
	  			@product.product_logos.create(logo: image) rescue ""
	  		end
	  	end
	  end
		redirect_to products_path
  end

  def destroy
    @product.destroy
    redirect_to products_path
  end

	private
		def product_params
			params.permit(:name, :description, :popularity,  :release_date, :revenue, :distributor_id )
		end

		def find_product
			@product = Product.find(params[:id])
		end
end
