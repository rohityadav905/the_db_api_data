class ErrorsController < ApplicationController
	def not_found
		@status = 400
		render status: 404
	end

	def internal_server
		@status = 500
		render status: 500
	end

	def unprocessable
		@status = 422
		render status: 422
	end

	def unacceptable
		@status = 406
		render status: 406
	end
end