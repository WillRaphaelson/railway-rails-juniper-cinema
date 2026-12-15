class ShowtimesController < ApplicationController
  def index
    @day = Program::DAYS.key?(params[:day]) ? params[:day] : Program::DAYS.keys.first
    @listings = Program::FILMS.map do |film|
      [film, film.fetch(:times).fetch(@day)]
    end
  end

  def show
    @film = Program.film(params[:slug])
    raise ActionController::RoutingError, "Film not found" unless @film
  end
end
