class UsersController < ApplicationController
  def index
    @doctors = User.doctors
  end

  def show
    @doctor = User.find(params[:id])
  end
end
