class ApplicationController < ActionController::Base
	before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:user_role, :first_name, :last_name, :phone_number, :address_1, :address_2, :city, :state, :country, :zipcode, :application_type_of_use, :application_name, :application_url, :application_summary])

    devise_parameter_sanitizer.permit(:account_update, keys: [:user_role, :first_name, :last_name, :phone_number, :address_1, :address_2, :city, :state, :country, :zipcode, :application_type_of_use, :application_name, :application_url, :application_summary])
  end
end
