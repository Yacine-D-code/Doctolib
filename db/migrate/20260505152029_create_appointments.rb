class CreateAppointments < ActiveRecord::Migration[8.1]
  def change
    create_table :appointments do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :doctor_id
      t.datetime :date
      t.string :motif
      t.integer :age

      t.timestamps
    end
  end
end
