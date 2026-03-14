# Preview all emails at http://localhost:3000/rails/mailers/enrollment_mailer_mailer
class EnrollmentMailerPreview < ActionMailer::Preview

  # Preview this email at http://localhost:3000/rails/mailers/enrollment_mailer_mailer/confirmation_message
  def confirmation_message
    EnrollmentMailer.confirmation_message
  end

end
