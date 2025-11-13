class Product < ApplicationRecord
	# validates :name, :sku_ei, presence: true
	# validates :name, :sku_ei, uniqueness: true

	has_many :product_product_types, dependent: :destroy
	has_many :product_types, through: :product_product_types
	belongs_to :brand
	belongs_to :group

	has_many :product_categories, dependent: :destroy
	has_many :categories, through: :product_categories
	
	accepts_nested_attributes_for :product_types, allow_destroy: true

	belongs_to :distributor, class_name: "User", foreign_key: "distributor_id", optional: true
	has_many :product_logos,     dependent: :destroy

	PRODUCT_STATUS      =  ["DRAFT", "SUBMITTED", "APPROVED"]
	CSV_COLUMNS         =  ["name", "description", "popularity", "release_date", "revenue", "status"]

	scope :product_status_draft,      ->  { where(status: "DRAFT") }
  scope :product_status_submitted,  ->  { where(status: "SUBMITTED") }
  scope :product_status_approved,   ->  { where(status: "APPROVED") }
	
	before_create :change_status_to_draft
	before_save :update_hyphenated_name

	def update_hyphenated_name
		self.hyphenated_name = self.name.parameterize if self.name_changed?
	end

	def change_status_to_draft
		self.status = "DRAFT"
	end	

	def self.search(search, distributor_ids)
	 if search
	   Product.where(distributor_id: distributor_ids).where(['name LIKE ?', "%#{search}%"])
	 else
	   Product.where(distributor_id: distributor_ids)
	 end
	end

	def self.search_product(product_search)
		if product_search
      where("lower(name) LIKE ?", "%#{product_search}%")
    else
      all
    end
	end
end

