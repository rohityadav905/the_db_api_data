ActiveAdmin.register PublisherDistributor do
	menu priority: 4
	permit_params :publisher_id, :distributor_id, :status

	scope :all, default: true
	scope :pending
	scope :accepted
	scope :rejected
	scope :cancelled

	filter :publisher_id, as: :select, collection: User.all.publisher_users.map{|x| [x.email, x.id]}, include_blank: true
	filter :distributor_id, as: :select, collection: User.all.distributor_users.map{|x| [x.email, x.id]}, include_blank: true
 	filter :status, as: :select, collection: PublisherDistributor::REQUEST_STATUS.map(&:reverse), include_blank: true

	form html: { multipart: true }  do |f|
		f.inputs do
			f.input :publisher_id, as: :select, collection: User.all.publisher_users.map{|x| [x.email, x.id]}, include_blank: false
			f.input :distributor_id, as: :select, collection: User.all.distributor_users.map{|x| [x.email, x.id]}, include_blank: false
			f.input :status, as: :select, collection: PublisherDistributor::REQUEST_STATUS.map(&:reverse), include_blank: false
		end
		f.actions
	end

	show do
    attributes_table do
    	row 'Status' do |req|
    		req.request_status
    	end
      row :publisher
      row :distributor
			row :created_at
  		row :updated_at
    end
    active_admin_comments
  end

  index do
  	selectable_column
		id_column
		column 'Status' do |req|
  		req.request_status
  	end
		column :publisher
		column :distributor
		column :created_at
    column :updated_at
    actions
  end

  controller do 
  	def create
  		PublisherDistributor.find_or_create_by(publisher_id: params[:publisher_distributor][:publisher_id], distributor_id: params[:publisher_distributor][:distributor_id]).update(status: params[:publisher_distributor][:status])
  		flash[:notice] = "Publisher distributor was successfully created."
  		redirect_to admin_publisher_distributors_path
  	end
  end
end