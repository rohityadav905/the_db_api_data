class ProductType < ApplicationRecord
	has_many :product_product_types, dependent: :destroy
	has_many :products, through: :product_product_types
	accepts_nested_attributes_for :products, allow_destroy: true
end
