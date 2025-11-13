class Category < ApplicationRecord
	has_many :product_categories, dependent: :destroy
	has_many :products, through: :product_categories
	has_many :sub_categories, dependent: :destroy

	validates :name, presence: true
	validates :name, uniqueness: true
end
