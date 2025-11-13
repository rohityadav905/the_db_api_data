class PublisherDistributor < ApplicationRecord
	belongs_to :distributor, class_name: "User", foreign_key: "distributor_id"
	belongs_to :publisher,   class_name: "User", foreign_key: "publisher_id"

	REQUEST_STATUS  =  { 1 => "PENDING", 2 => "ACCEPTED", 3 => "REJECTED", 4 => "CANCELLED" }

	scope :pending,     ->  { where(status: 1) }
  scope :accepted,    ->  { where(status: 2) }
  scope :rejected,    ->  { where(status: 3) }
  scope :cancelled,   ->  { where(status: 4) }

	def request_status
		REQUEST_STATUS[self.status]
	end
end
