class InboxController < ApplicationController
  before_action :authenticate_user!

  def index
    @appointment_requests =
      current_user.practice.appointment_requests.order(created_at: :desc)
  end
end