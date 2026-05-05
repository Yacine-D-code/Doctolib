class AppointmentsController < ApplicationController
  before_action :authenticate_user!

  def index
    # Docteur voit SES rdv
    @appointments = current_user.doctors_appointments
                                .includes(:user)
  end

  def show
    @appointment = Appointment.find(params[:id])
  end
end
