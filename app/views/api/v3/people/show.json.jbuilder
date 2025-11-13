if @person.present?
	json.partial!    'api/v3/people/person', person: @person
end
