class Api::V3::PeopleController < Api::ApiController
	before_action :authenticate_user!
  before_action :get_person, only: [:show]

  def show
  	begin

    rescue => e
      render json: {status_code: 34, status_message: "The resource you requested could not be found."}
    end
  end

  private
  	def get_person
  		id       =  params.require(:id)
  		@person  =  Person.find(id)
  	end
end