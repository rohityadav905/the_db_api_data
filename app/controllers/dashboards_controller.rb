class DashboardsController < ApplicationController
	before_action :authenticate_user!

	def index
		
	end

	def get_api_key
		
	end

	def reset_api_key
		begin
			current_user.reset_api_key
		rescue => e
			flash[:notice] = e.message
		end
		redirect_to get_api_key_path
	end

	def publisher_connect
		@distributor_users = User.all.distributor_users
		@pending_requests  = PublisherDistributor.all.pending.where(publisher_id: current_user.id)
		@accepted_requests = PublisherDistributor.all.accepted.where(publisher_id: current_user.id)
	end

	def distributor_connect
		@pending_requests   = PublisherDistributor.all.pending.where(distributor_id: current_user.id)
		@accepted_requests  = PublisherDistributor.all.accepted.where(distributor_id: current_user.id)
	end

	def send_request_to_distributor
		distributor_id = params.require(:distributor_id)
		pub_dis = PublisherDistributor.find_by(publisher_id: current_user.id, distributor_id: distributor_id)
		# pub_dis.update(status: 1)
		unless pub_dis.present?
			pub_dis = PublisherDistributor.create(publisher_id: current_user.id, distributor_id: distributor_id)
		end
		redirect_to publisher_connect_path
	end

	def accept_publisher_request
		publisher_id = params.require(:publisher_id)
		pub_dis = PublisherDistributor.find_by(publisher_id: publisher_id, distributor_id: current_user.id)
		pub_dis.update(status: 2) if pub_dis.present?
		redirect_to distributor_connect_path
	end

	def reject_publisher_request
		publisher_id = params.require(:publisher_id)
		pub_dis = PublisherDistributor.find_by(publisher_id: publisher_id, distributor_id: current_user.id)
		pub_dis.update(status: 3) if pub_dis.present?
		redirect_to distributor_connect_path
	end
end