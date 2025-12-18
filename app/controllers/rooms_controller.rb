class RoomsController < ApplicationController
  def index
    @hotels = Hotel.includes(:rooms)
  end

  def show
    @room = Room.find(params[:id])
    @booking = Booking.new
  end
end
