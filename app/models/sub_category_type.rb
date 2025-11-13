class SubCategoryType < ApplicationRecord
	belongs_to :sub_category
	has_many :sub_category_options, dependent: :destroy
	validates :type_id, presence: true
	validates :type_id, uniqueness: true
end
