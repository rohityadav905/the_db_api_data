class Person < ApplicationRecord
	# has_one_attached :profile
	has_attached_file :profile, styles: { w45: "45x68>", w92: "92x138>", w154: "154x231>", w185: "185x278>", w300: "300x450>", w342: "342x513>", w500: "500x750>", w780: "780x1170>", h632: "421x632>", w1280: "1280x1922>" }, default_url: "/assets/no_image.png", path: "/t/p/:style/:filename"
  validates_attachment_content_type :profile, content_type: /\Aimage\/.*\z/

  before_save :rename_profile, if: :profile_file_name_changed?

  def rename_profile
    #profile_file_name - important is the first word - profile - depends on your column in DB table
    extension = File.extname(profile_file_name).downcase
    self.profile.instance_write :file_name, "#{SecureRandom.alphanumeric(20) + Time.now.to_i.to_s}#{extension}"
  end
end
