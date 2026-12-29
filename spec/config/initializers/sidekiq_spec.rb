# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'config/initializers/sidekiq.rb' do
  subject(:load_initializer) { load Rails.root.join('config', 'initializers', 'sidekiq.rb').to_s }

  let(:logger) { instance_double(ActiveSupport::Logger, info: nil, warn: nil) }
  let(:redis_url) { 'rediss://default:redispassword@sterling.example.io:6379' }

  before do
    allow(ENV).to receive(:fetch).and_call_original
    allow(ENV).to receive(:fetch).with('REDIS_URL', 'redis://localhost:6379/0').and_return(redis_url)
    allow(Rails).to receive(:logger).and_return(logger)
    allow(Sidekiq).to receive(:configure_server)
    allow(Sidekiq).to receive(:configure_client)
  end

  it 'logs the redis connection with the credentials redacted' do
    load_initializer
    expect(logger).to have_received(:info).with(
      'Sidekiq configured with Redis: rediss://[REDACTED]@sterling.example.io:6379'
    )
  end

  it 'does not log the password' do
    load_initializer
    expect(logger).to have_received(:info).with(satisfy { |message| !message.include?('redispassword') })
  end

  it 'does not log the user' do
    load_initializer
    expect(logger).to have_received(:info).with(satisfy { |message| !message.include?('default') })
  end
end
