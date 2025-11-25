# 应用程序基础控制器
# 所有控制器都继承自此类
class ApplicationController < ActionController::Base
  # 防止CSRF攻击
  protect_from_forgery with: :exception

  # 使用 helper_method 使以下方法在视图中可用
  helper_method :current_user, :logged_in?

  private

  # 获取当前登录用户
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  # 检查用户是否已登录
  def logged_in?
    current_user.present?
  end

  # 要求用户必须登录
  def require_login
    unless logged_in?
      flash[:alert] = '请先登录'
      redirect_to new_session_path
    end
  end

  # 设置当前用户
  def log_in(user)
    session[:user_id] = user.id
    @current_user = user
  end

  # 退出登录
  def log_out
    session[:user_id] = nil
    @current_user = nil
  end
end
