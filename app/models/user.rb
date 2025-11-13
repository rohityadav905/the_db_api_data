class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

 	has_many :distributed_products, class_name: "Product", foreign_key: "distributor_id" 
  # Find all distributors

  has_many :received_distributor_users, class_name: "PublisherDistributor", foreign_key: "distributor_id"
  has_many :distributor_users, through: :received_distributor_users, source: :publisher

  # Find all publishers
	has_many :received_publisher_users,   class_name: "PublisherDistributor", foreign_key: "publisher_id"
	has_many :publisher_users, through: :received_publisher_users, source: :distributor

	USER_ROLES      =  { 1 => "PUBLISHER", 2 => "DISTRIBUTOR" }

	APPLICATION_TYPES_OF_USER = ["Desktop Application", "Mobile Application", "Hardware/Embedded", "Website", "Education", "Personal"]

  scope :publisher_users,      ->  { where(user_role: 1) }
  scope :distributor_users,    ->  { where(user_role: 2) }

  before_save  :generate_api_key
  validate     :assign_user_role, if: :new_record?

  def user_role_status
		USER_ROLES[self.user_role.to_i]
	end

	def assign_user_role
	 	(self.user_role = 1) unless self.user_role.present?
  end

  def generate_api_key
  	begin
  		unless self.api_key.present?
  			self.api_key = SecureRandom.hex
  		end
  	rescue => e
  		Rails.logger.error e.message
  	end
  end

  def reset_api_key
  	self.update(api_key: SecureRandom.hex)
  end
end
