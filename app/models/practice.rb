class Practice < ApplicationRecord
    has_many :users
    has_many :appointment_requests
end
