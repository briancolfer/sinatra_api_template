# typed: false
# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SinatraApiTemplate::API do
  include Rack::Test::Methods
  include OpenapiFirst::Test::Methods[described_class]

  before do
    header 'Host', 'localhost'
  end

  it 'returns 200 when checking if server is healthy' do
    get '/health'
    expect(last_response.status).to eq(200)
  end

  it 'reports okay when api server is healthy' do
    get '/health'

    expect(JSON.parse(last_response.body)).to eq('status' => 'okay')
  end

  it 'returns 200 when requesting the application version' do
    get '/version'
    expect(last_response.status).to eq(200)
  end

  it 'reports the application version' do
    get '/version'

    expect(JSON.parse(last_response.body)).to eq('version' => SinatraApiTemplate::VERSION)
  end

  context 'when requesting the removed versioned health endpoint' do
    let(:app) { described_class }

    it 'returns 404' do
      get '/api/v1/health'

      expect(last_response.status).to eq(404)
    end
  end

  context 'when a JSON request body is empty' do
    let(:app) do
      Class.new(described_class) do
        post '/test/json' do
          JSON.generate(json_body)
        end
      end
    end

    before do
      post '/test/json', '', { 'CONTENT_TYPE' => 'application/json' }
    end

    it 'returns 400' do
      expect(last_response.status).to eq(400)
    end

    it 'explains that the body must contain JSON' do
      expect(JSON.parse(last_response.body)).to eq(
        'error' => 'request body must contain JSON'
      )
    end
  end
end
