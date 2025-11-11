# frozen_string_literal: true

class ForecastService
  ZIP_CODE_REGEX = /\b\d{5}(?:-\d{4})?\b/

  def initialize(address: nil)
    @address = address
    @cache = CacheService.instance
  end

  def call
    begin
      validate_input!
      if (cached = @cache.get(@zip_code))
        return success(data: cached, from_cache: true)
      end

      data = fetch_from_api
      return failure("Unable to fetch weather data") unless data

      @cache.set(@zip_code, data, ttl: 30.minutes)
      success(data: data, from_cache: false)
    rescue => e
      failure(e.message)
    end
  end

  private

  def validate_input!
    raise "Please enter a valid address" if @address.blank?
    raise "Please enter a valid zip code in the address" unless @address.match?(ZIP_CODE_REGEX)
    @zip_code = @address[ZIP_CODE_REGEX]
  end

  def fetch_from_api
    WeatherApiClient.new.fetch(@zip_code)
  end

  def success(data:, from_cache:)
    OpenStruct.new(success?: true,
                   data: data,
                   from_cache: from_cache)
  end

  def failure(error)
    OpenStruct.new(success?: false,
                   error: error)
  end
end
