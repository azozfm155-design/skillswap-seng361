class SessionsController < ApplicationController
  skip_before_action :require_login

  def new; end

  def create
    user = User.find_by(email: params[:email].to_s.strip.downcase)
    return redirect_to(login_path, alert: "Wrong email or password") unless user&.authenticate(params[:password])
    reset_session
    session[:user_id] = user.id
    redirect_to root_path
  end

  def register
    user = User.new(params.permit(:name, :email, :password))
    return redirect_to(login_path, alert: user.errors.full_messages.to_sentence) unless user.save
    reset_session
    session[:user_id] = user.id
    redirect_to root_path
  end

  def destroy
    reset_session
    redirect_to login_path
  end
end
