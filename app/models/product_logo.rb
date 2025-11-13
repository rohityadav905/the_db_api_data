class ProductLogo < ApplicationRecord
	belongs_to :product
  has_attached_file :logo, styles: { w45: "45x68>", w92: "92x138>", w154: "154x231>", w185: "185x278>", w300: "300x450>", w342: "342x513>", w500: "500x750>", w780: "780x1170>", h632: "421x632>", w1280: "1280x1920>", w250: "250x250" }, default_url: "/assets/no_image.png", path: "/t/p/:style/:filename"
  validates_attachment_content_type :logo, content_type: /\Aimage\/.*\z/

  before_save :rename_logo, if: :logo_file_name_changed?

  def rename_logo
    #logo_file_name - important is the first word - logo - depends on your column in DB table
    extension = File.extname(logo_file_name).downcase
    self.logo.instance_write :file_name, "#{SecureRandom.alphanumeric(20) + Time.now.to_i.to_s}#{extension}"
  end
end
