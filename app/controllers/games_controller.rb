class GamesController < ApplicationController

  require 'open-uri'
  require 'json'
  url = "https://dictionary.lewagon.com/"

  def new()
    #random grid of letter and a form
    @letters = Array.new(10) {("A".."Z").to_a.sample}
    session[:start_time] = Time.now
    #submit with post to score action
  end

  def score()
    @letters = params[:letters]
    @word = params[:answer]

    if session[:score].nil?
      session[:score] = 0
    end

    # session[:score] = session[:score].to_i

    url = "https://dictionary.lewagon.com/#{@word}"
    response = URI.open(url).read
    @data = JSON.parse(response)

    word_letters = @word.upcase.chars
    grid_letters = @letters.chars
    @valid = word_letters.all? { |char| word_letters.count(char) <= grid_letters.count(char)}

    if @data["found"] && @valid
      length_word = @word.length
      time_taken = Time.now - Time.parse(session[:start_time])
      time_score = [10 - time_taken, 0].max
      total_score = length_word + time_score
      session[:score] += total_score
    end

  end

end
