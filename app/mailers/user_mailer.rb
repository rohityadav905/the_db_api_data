class UserMailer < ApplicationMailer
	default from: "no-reply@thevapordb.com"

  def sent_subscription_request_to_owner(user_email)
  	@user_email = user_email
    mail(to: ENV['OWNER_EMAIL'], subject: "Subscription request in VaportDB!").tap do |message|
      message.mailgun_options = {
        "tag" => ["abtest-option-a", "beta-user"],
        "tracking-opens" => true,
        "tracking-clicks" => "htmlonly"
      }
    end
  end
end 