class SessionsController < ApplicationController
  skip_before_action :verify_authenticity_token

  def create
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      render json: { status: "ok", user: { id: user.id, email: user.email } }, status: :ok
    else
      render json: { status: "error", message: "Invalid credentials" }, status: :unauthorized
    end
  end
end
