# 会话控制器
# 负责用户登录和登出
class SessionsController < ApplicationController
  def new; end

  def create
    user = User.find_by(email: params[:email])
    
    if user&.authenticate(params[:password])
      log_in(user)
      redirect_to root_path, notice: '登录成功'
    else
      flash.now[:alert] = '邮箱或密码不正确'
      render :new
    end
  end

  def destroy
    log_out
    redirect_to root_path, notice: '已退出登录'
  end
end
