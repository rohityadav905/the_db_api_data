module Authentication
	extend ActiveSupport::Concern

	included do 
		before_action :current_user
		helper_method :current_user
	end

	private

	def current_user
		session[:current_user]
	end

	def user_signed_in?
		session[:current_user].present?
	end

	def authenticate_user!
		render json: {status_message: "Invalid API key: You must be granted a valid key.", success: false, status_code: 7} unless user_signed_in?
	end
end