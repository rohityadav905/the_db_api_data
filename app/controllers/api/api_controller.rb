class Api::ApiController < ActionController::Base
	before_action :find_current_user
	include Authentication
	PER_PAGE = 10

	# overwrite devise method
  def find_current_user
  	begin
	  	token = params.require(:api_key)
			@current_user ||= User.find_by_api_key(token)
			raise "User is not present with this #{token}." unless @current_user.present?
			session[:current_user] = @current_user
			@distributor_ids = @current_user.received_publisher_users.accepted.collect(&:distributor_id) if @current_user.present?
		rescue => e
			session[:current_user] = ""
			render json: {status_message: "Invalid API key: You must be granted a valid key.", success: false, status_code: 7}
		end
  end
end