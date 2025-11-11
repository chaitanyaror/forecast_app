require 'redis'
require 'dotenv'

Dotenv.load(".env.#{Rails.env}") if defined?(Dotenv)

RedisClient = Redis.new(url: ENV["REDIS_URL"])