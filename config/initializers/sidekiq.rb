# frozen_string_literal: true

# Sidekiq configuration for background job processing

require 'sidekiq'
# Loaded here so the Redis URL can be redacted before it reaches the logs.
require_relative '../../lib/util'

redis_url = ENV.fetch('REDIS_URL', 'redis://localhost:6379/0')

redis_config = { url: redis_url }
if redis_url.start_with?('rediss://')
  redis_config[:ssl_params] = { verify_mode: OpenSSL::SSL::VERIFY_NONE }
end

Sidekiq.configure_server do |config|
  config.redis = redis_config
end

Sidekiq.configure_client do |config|
  config.redis = redis_config
end

Rails.logger.info "Sidekiq configured with Redis: #{Util.redact_uri_credentials(redis_url)}"
