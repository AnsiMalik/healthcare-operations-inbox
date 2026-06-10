class CreateAppointmentRequests < ActiveRecord::Migration[7.2]
  def change
    create_table :appointment_requests do |t|
      t.string :patient_name
      t.string :phone
      t.string :status
      t.references :practice, null: false, foreign_key: true

      t.timestamps
    end
  end
end
