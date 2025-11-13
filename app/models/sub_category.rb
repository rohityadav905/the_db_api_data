class SubCategory < ApplicationRecord
	belongs_to :category
	has_many :sub_category_options, dependent: :destroy
	has_many :sub_category_types, dependent: :destroy
	
	validates :name, presence: true

	before_save :update_hyphenated_name

	def update_hyphenated_name
		self.hyphenated_name = self.name.parameterize if self.name_changed?
	end
end
