json.page              params[:page]
json.results do 
	json.partial!  'api/v3/products/discover_product', collection: @products, as: :product
end
json.total_results    @total_results.count rescue 0
json.total_pages      @products.total_pages

