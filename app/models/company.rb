class Company < ApplicationRecord
	has_many :brands, dependent: :destroy
	validates :name, presence: true
	validates :name, uniqueness: true

	before_save :update_hyphenated_name

	def update_hyphenated_name
		self.hyphenated_name = self.name.parameterize if self.name_changed?
	end

	def self.search_company(search)
		if search
      where("lower(name) LIKE ?", "%#{search}%")
    else
      all
    end
	end
end
