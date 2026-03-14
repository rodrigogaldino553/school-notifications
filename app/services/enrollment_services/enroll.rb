module EnrollmentServices
  class Enroll
    
    attr_reader :user, :group, :enrollment
    
    def initialize(user, group)
      @user = user
      @group = group
    end
      
    def call
      enroll_confirmation_message if enroll
    end
    
    private
    
    def enroll
      @enrollment = Enrollment.create!(user: user, group: group)
    end
    
    def enroll_confirmation_message
      EnrollmentMailer.confirmation_message(enrollment).deliver_later
    end
  end
end
