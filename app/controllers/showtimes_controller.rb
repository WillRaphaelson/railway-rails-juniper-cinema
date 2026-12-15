class ShowtimesController < ApplicationController
  def index
    @day = Program::DAYS.key?(params[:day]) ? params[:day] : Program::DAYS.keys.first
    @matinees_only = params[:matinees] == "1"
    @listings = Program::FILMS.filter_map do |film|
      times = film.fetch(:times).fetch(@day)
      times = times.select { |time| time < "17:00" } if @matinees_only
      [film, times] unless times.empty?
    end
  end

  def show
    @film = Program.film(params[:slug])
    raise ActionController::RoutingError, "Film not found" unless @film
  end
end
