# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'config/initializers/000_mongodb.rb' do
  subject(:load_initializer) { load Rails.root.join('config', 'initializers', '000_mongodb.rb').to_s }

  let(:logger) { instance_double(ActiveSupport::Logger, info: nil, warn: nil) }
  let(:uri) { 'mongodb://dbuser:dbpassword@127.0.0.1:27017/cg_test' }
  let(:indexes) { instance_double(Mongo::Index::View, create_one: nil) }
  let(:collection) { instance_double(Mongo::Collection, indexes: indexes) }

  before do
    allow(ENV).to receive(:fetch).and_call_original
    allow(ENV).to receive(:fetch).with('MONGOLAB_URI', 'mongodb://localhost:27017/orfheo').and_return(uri)
    allow(Rails).to receive(:logger).and_return(logger)
    allow(MONGO_CLIENT).to receive(:[]).and_return(collection)
  end

  it 'logs the connection with the credentials redacted' do
    load_initializer
    expect(logger).to have_received(:info).with('MongoDB connected: mongodb://[REDACTED]@127.0.0.1:27017/cg_test')
  end

  it 'does not log the password' do
    load_initializer
    expect(logger).to have_received(:info).with(satisfy { |message| !message.include?('dbpassword') })
  end

  it 'does not log the user' do
    load_initializer
    expect(logger).to have_received(:info).with(satisfy { |message| !message.include?('dbuser') })
  end

  context 'when the index creation fails with a message containing the uri' do
    let(:indexes) { instance_double(Mongo::Index::View) }
    let(:failure) do
      Mongo::Error::OperationFailure.new('Index failed on mongodb://dbuser:dbpassword@127.0.0.1:27017/cg_test')
    end

    before do
      allow(indexes).to receive(:create_one).and_raise(failure)
    end

    it 'does not log the password' do
      load_initializer
      expect(logger).to have_received(:warn).with(satisfy { |message| !message.include?('dbpassword') })
    end

    it 'does not log the user' do
      load_initializer
      expect(logger).to have_received(:warn).with(satisfy { |message| !message.include?('dbuser') })
    end
  end
end
