class SubCategoryOption < ApplicationRecord
	belongs_to :sub_category
	belongs_to :group
	belongs_to :sub_category_type
	validates :variant_name, presence: true
end
