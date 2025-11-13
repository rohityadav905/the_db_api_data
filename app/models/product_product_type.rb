class ProductProductType < ApplicationRecord
	belongs_to :product
	belongs_to :product_type

	accepts_nested_attributes_for :product
  accepts_nested_attributes_for :product_type
end
