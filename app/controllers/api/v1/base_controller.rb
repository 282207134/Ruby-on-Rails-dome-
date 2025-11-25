# API基础控制器
# 所有API控制器继承自此类，统一处理错误和认证
module Api
  module V1
    class BaseController < ActionController::API
      before_action :set_default_format

      rescue_from ActiveRecord::RecordNotFound, with: :render_not_found

      private

      def set_default_format
        request.format = :json
      end

      def render_not_found(error)
        render json: { error: error.message }, status: :not_found
      end
    end
  end
end
