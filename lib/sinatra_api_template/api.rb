# typed: strict
# frozen_string_literal: true

module SinatraApiTemplate
  # Sinatra API exposing the application's HTTP endpoints.
  class API < Sinatra::Base
    extend T::Sig

    configure do
      set :show_exceptions, false
      set :raise_errors, false
    end

    before do
      content_type :json
    end

    helpers do
      sig do
        params(
          status_code: Integer,
          payload: T::Hash[Symbol, T.untyped]
        ).returns(T.untyped)
      end
      def halt_json(status_code, payload)
        content_type :json
        halt status_code, JSON.generate(payload)
      end

      sig { returns(T::Hash[String, T.untyped]) }
      def json_body
        request.body.rewind
        body = request.body.read
        halt_json(400, error: 'request body must contain JSON') if body.empty?

        JSON.parse(body)
      rescue JSON::ParserError
        halt_json(400, error: 'request body must be valid JSON')
      end
    end

    get '/health' do
      JSON.generate(status: 'okay')
    end

    get '/version' do
      JSON.generate(version: VERSION)
    end
  end
end
