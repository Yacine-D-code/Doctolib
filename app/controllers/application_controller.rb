class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  def new
    @doctor = User.find(params[:user_id])
    @appointment = Appointment.new
  end

  def create
    @doctor = User.find(params[:user_id])
    @appointment = Appointment.new(appointment_params)
    @appointment.user = current_user
    @appointment.doctor = @doctor
    if @appointment.save
      redirect_to appointments_path, notice: "RDV confirmé !"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def appointment_params
    params.require(:appointment).permit(:date, :motif, :age)
  end
end
