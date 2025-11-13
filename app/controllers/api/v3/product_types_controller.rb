class Api::V3::ProductTypesController < Api::ApiController
  
   def index
  	begin
  		@product_types = ProductType.all
    	@message = "List of product types."
    rescue => e
      render json: {status_code: 34, status_message: "The resource you requested could not be found."}
    end
  end

  def product_list
  	begin
  		@product_types = ProductType.all.includes(:products)
    	@message = "List of product types."
    rescue => e
      render json: {status_code: 34, status_message: "The resource you requested could not be found."}
    end
  end
end