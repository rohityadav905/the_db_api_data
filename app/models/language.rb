class Language < ApplicationRecord
	default_scope lambda {order("iso_639_1 asc")}
end
