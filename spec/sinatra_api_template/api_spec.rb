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
    get '/api/v1/health'
    expect(last_response.status).to eq(200)
  end

  it 'reports okay when api server is healthy' do
    get '/api/v1/health'

    expect(JSON.parse(last_response.body)).to include('status' => 'okay')
  end
end
