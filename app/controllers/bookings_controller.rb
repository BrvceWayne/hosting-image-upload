class BookingsController < ApplicationController
  def create
    @room = Room.find(params[:room_id])
    @booking = Booking.new(booking_params)
    @booking.room = @room

    if @booking.save
      redirect_to room_path(@room), notice: "Réservation confirmée !", status: :see_other
    else
      redirect_to room_path(@room), alert: "Erreur : veuillez sélectionner des dates.", status: :see_other
    end
  end

  private

  def booking_params
    params.require(:booking).permit(:start_date, :end_date)
  end
end
