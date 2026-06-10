class AppointmentRequestsController < ApplicationController
  before_action :authenticate_user!

  def new
    @appointment_request = AppointmentRequest.new
  end

  def create
    @appointment_request = AppointmentRequest.new(appointment_request_params)

    # 🔑 IMPORTANT: attach to current user's practice (multi-tenant rule)
    @appointment_request.practice = current_user.practice
    @appointment_request.status = "pending"

    if @appointment_request.save
      redirect_to inbox_path, notice: "Appointment request created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def move_to_review
  @appointment_request = AppointmentRequest.find(params[:id])
  @appointment_request.update(status: "in_review")

  redirect_to inbox_path, notice: "Moved to review"
end

def assign
  @appointment_request = AppointmentRequest.find(params[:id])
  @appointment_request.update(status: "assigned")

  redirect_to inbox_path, notice: "Assigned"
end

def complete
  @appointment_request = AppointmentRequest.find(params[:id])
  @appointment_request.update(status: "completed")

  redirect_to inbox_path, notice: "Marked completed"
end

  private

  def appointment_request_params
    params.require(:appointment_request).permit(:patient_name, :phone)
  end
end