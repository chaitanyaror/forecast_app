class ForecastsController < ApplicationController
  def new
  end

  def create
    result = ForecastService.new(address: params[:address]).call

    if result.success?
      @data = result[:data]
      @from_cache = result[:from_cache]
      render :show
    else
      flash[:error] = result[:error]
      render :new
    end
  end
end
