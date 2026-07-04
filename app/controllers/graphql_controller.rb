# frozen_string_literal: true

class GraphqlController < ApplicationController
  def execute
    variables = prepare_variables(params[:variables])
    result = DiscountPaoSchema.execute(
      params[:query],
      variables: variables,
      context: graphql_context,
      operation_name: params[:operationName]
    )
    render json: result
  rescue StandardError => e
    raise e unless Rails.env.development?

    handle_error_in_development(e)
  end

  private

  def graphql_context
    {
      current_user: current_user_from_token,
      request: request
    }
  end

  def current_user_from_token
    header = request.headers["Authorization"]
    token = header&.split&.last if header&.start_with?("Bearer ")
    decoded = JsonWebToken.decode(token) if token
    User.find_by(id: decoded[:user_id]) if decoded
  end

  def prepare_variables(variables_param)
    case variables_param
    when String then variables_param.present? ? JSON.parse(variables_param) : {}
    when Hash then variables_param
    when ActionController::Parameters then variables_param.to_unsafe_hash
    else {}
    end
  end

  def handle_error_in_development(error)
    logger.error error.message
    logger.error error.backtrace.join("\n")
    render json: { errors: [{ message: error.message, backtrace: error.backtrace }], data: {} },
           status: :internal_server_error
  end
end
