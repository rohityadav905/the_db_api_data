class Country < ApplicationRecord
	default_scope lambda {order("iso_3166_1 asc")}
end
