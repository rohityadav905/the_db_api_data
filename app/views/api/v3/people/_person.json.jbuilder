if person.present?
	json.birthday                      person.birthday
	json.known_for_department          person.known_for_department
	json.deathday                      person.deathday
	json.id            			           person.id
	json.name                          person.name
	json.also_known_as                 person.also_known_as
	json.gender                        person.gender
	json.biography                     person.biography
	json.popularity            		     person.popularity
	json.place_of_birth                person.place_of_birth
	json.profile_path                  ("/" + person.profile_file_name) rescue " "
	json.adult                         person.adult
	json.homepage                      person.homepage
end