class Brand < ApplicationRecord
	has_many :products, dependent: :destroy
	belongs_to :company

	validates :name, presence: true
	validates :name, uniqueness: true

	before_save :update_hyphenated_name

	def update_hyphenated_name
		self.hyphenated_name = self.name.parameterize if self.name_changed?
	end

	def self.search_brand(search)
		if search
      where("lower(name) LIKE ?", "%#{search}%")
    else
      all
    end
	end
end
