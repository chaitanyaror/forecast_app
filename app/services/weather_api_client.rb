# frozen_string_literal: true

class WeatherApiClient
  BASE_URL = ENV["OPENWEATHER_API_URL"]
  API_KEY = ENV["OPENWEATHER_API_KEY"]
  def initialize(http_client: Faraday.new)
    @http = http_client
  end

  def fetch(zip_code)
    response = @http.get(BASE_URL, {
      q: zip_code,
      appid: API_KEY,
      units: "metric" })
    return unless response.success?

    json = JSON.parse(response.body)
    {
      location: json["name"],
      temperature: json["main"]["temp"],
      high: json["main"]["temp_max"],
      low: json["main"]["temp_min"],
      description: json["weather"][0]["description"]
    }
  rescue => e
    Rails.logger.error("Weather API error: #{e.message}")
    nil
  end
end
