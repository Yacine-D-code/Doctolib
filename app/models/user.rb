class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :appointments, dependent: :destroy
  has_many :doctors_appointments,
    class_name: "Appointment", foreign_key: "doctor_id", dependent: :destroy

  scope :doctors,  -> { where(role: "doctor") }
  scope :patients, -> { where(role: "patient") }
  end
