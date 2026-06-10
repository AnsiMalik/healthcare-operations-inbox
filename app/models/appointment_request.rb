class AppointmentRequest < ApplicationRecord
  belongs_to :practice

  STATUSES = %w[pending in_review assigned completed]

  validates :status, inclusion: { in: STATUSES }
end
