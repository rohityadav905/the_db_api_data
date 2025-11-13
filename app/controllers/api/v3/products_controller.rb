class Api::V3::ProductsController < Api::ApiController
	before_action :authenticate_user!
  before_action :get_product, only: [:show, :images, :videos]

  def index
  	begin
  		@products = Product.all
    rescue => e
      render json: {status_code: 34, status_message: "The resource you requested could not be found."}
    end
  end

  def search
  	begin
  		query = params.require(:query)
  		@total_results = Product.all.search(query, @distributor_ids)
  		@products  =  @total_results.page(params[:page]).per(PER_PAGE)
    rescue => e
      render json: {status_code: 34, status_message: "The resource you requested could not be found."}
    end
  end

  def show
  	begin
    rescue => e
      render json: {status_code: 34, status_message: "The resource you requested could not be found."}
    end
  end

  def discover
  	begin
  		product_type_id =  params[:with_product_types]
  		@total_results  =  Product.where(distributor_id: @distributor_ids).joins(:product_types).where('product_types.id = ?', product_type_id)
  		@products  =  @total_results.page(params[:page]).per(PER_PAGE)
  	rescue => e
  		render json: {status_code: 34, status_message: "The resource you requested could not be found."}
  	end
  end

  def popular
  	begin
  		# sort with popularity
  		@total_results  =  Product.where(distributor_id: @distributor_ids).order(popularity: :desc)
  		@products  =  @total_results.page(params[:page]).per(PER_PAGE)
  	rescue => e
  		render json: {status_code: 34, status_message: "The resource you requested could not be found."}
  	end
  end

  def top_rated
  	begin
  		# sort with vote_average
  		@total_results  =  Product.where(distributor_id: @distributor_ids).order(popularity: :desc)
  		@products  =  @total_results.page(params[:page]).per(PER_PAGE)
  	rescue => e
  		render json: {status_code: 34, status_message: "The resource you requested could not be found."}
  	end
  end

  def promoted
  	begin
  		# sort with popularity
  		@total_results  =  Product.where(distributor_id: @distributor_ids).order(popularity: :desc)
  		@products  =  @total_results.page(params[:page]).per(PER_PAGE)
  	rescue => e
  		render json: {status_code: 34, status_message: "The resource you requested could not be found."}
  	end
  end

  def latest
  	begin
  		# Get the most newly created product. This is a live response and will continuously change.
  		@product  =  Product.where(distributor_id: @distributor_ids).order(created_at: :desc).first rescue nil
  	rescue => e
  		render json: {status_code: 34, status_message: "The resource you requested could not be found."}
  	end
  end

  def images
  	begin
  		
  	rescue => e
  		render json: {status_code: 34, status_message: "The resource you requested could not be found."}
  	end
  end
  
  private
  	def get_product
  		id = params.require(:id)
  		@product = Product.find(id)
  		unless @distributor_ids.include?(@product.distributor_id).present?
  			render json: {status_code: 404, status_message: "Permission denied."}
  		end
  	end
end