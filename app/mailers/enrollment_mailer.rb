class EnrollmentMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.enrollment_mailer.confirmation_message.subject
  #
  def confirmation_message(enrollment)
    @enrollment = enrollment
    mail to: @enrollment.user.email, subject: "You have been enrolled in the group #{@enrollment.group.name}"
  end
end
