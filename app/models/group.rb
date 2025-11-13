class Group < ApplicationRecord
	has_many :products, dependent: :destroy
	has_many :sub_category_options, dependent: :destroy

	validates :code, presence: true
	validates :code, uniqueness: true
end
