# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Util do
  describe '.redact_uri_credentials' do
    subject { described_class.redact_uri_credentials(uri) }

    context 'when the uri contains a user and a password' do
      let(:uri) { 'mongodb+srv://dbuser:dbpassword@cluster.example.net/orfheo?retryWrites=true' }

      it 'replaces the credentials with a redaction marker' do
        expect(subject).to eq('mongodb+srv://[REDACTED]@cluster.example.net/orfheo?retryWrites=true')
      end

      it 'does not expose the password' do
        expect(subject).not_to include('dbpassword')
      end

      it 'does not expose the user' do
        expect(subject).not_to include('dbuser')
      end
    end

    context 'when the password contains an at sign' do
      let(:uri) { 'rediss://default:pa@ssword@sterling.example.io:6379' }

      it 'redacts everything up to the last at sign' do
        expect(subject).to eq('rediss://[REDACTED]@sterling.example.io:6379')
      end
    end

    context 'when the uri contains only a user' do
      let(:uri) { 'mongodb://dbuser@cluster.example.net/orfheo' }

      it 'replaces the user with a redaction marker' do
        expect(subject).to eq('mongodb://[REDACTED]@cluster.example.net/orfheo')
      end
    end

    context 'when the uri lists several hosts' do
      let(:uri) { 'mongodb://dbuser:dbpassword@host1.example.net:27017,host2.example.net:27017/orfheo' }

      it 'keeps every host' do
        expect(subject).to eq('mongodb://[REDACTED]@host1.example.net:27017,host2.example.net:27017/orfheo')
      end
    end

    context 'when the uri has no credentials' do
      let(:uri) { 'redis://localhost:6379/0' }

      it 'returns the uri unchanged' do
        expect(subject).to eq('redis://localhost:6379/0')
      end
    end

    context 'when the value is not a uri' do
      let(:uri) { 'localhost:27017' }

      it 'returns the value unchanged' do
        expect(subject).to eq('localhost:27017')
      end
    end

    context 'when the value is nil' do
      let(:uri) { nil }

      it 'returns an empty string' do
        expect(subject).to eq('')
      end
    end

    context 'when the uri appears inside a longer message' do
      let(:uri) { 'Index failed on mongodb://dbuser:dbpassword@127.0.0.1:27017/cg_test' }

      it 'redacts the credentials and keeps the rest of the message' do
        expect(subject).to eq('Index failed on mongodb://[REDACTED]@127.0.0.1:27017/cg_test')
      end
    end
  end
end
