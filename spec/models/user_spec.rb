require 'rails_helper'

# 用户模型测试
RSpec.describe User, type: :model do
  describe '验证规则' do
    it '需要邮箱' do
      user = User.new(username: 'test', password: '123456')
      expect(user).not_to be_valid
    end

    it '需要唯一的邮箱' do
      User.create!(email: 'test@example.com', username: 'user1', password: '123456')
      user2 = User.new(email: 'test@example.com', username: 'user2', password: '123456')
      expect(user2).not_to be_valid
    end

    it '密码长度至少为6位' do
      user = User.new(email: 'test@example.com', username: 'test', password: '123')
      expect(user).not_to be_valid
    end

    it '能够成功创建用户' do
      user = User.create(email: 'test@example.com', username: 'tester', password: '123456')
      expect(user).to be_valid
      expect(user.persisted?).to be true
    end
  end

  describe '关联关系' do
    it '可以创建店铺' do
      user = User.create!(email: 'test@example.com', username: 'test', password: '123456')
      store = user.stores.create!(name: '测试店铺', status: 'draft')
      expect(user.stores).to include(store)
    end

    it '可以创建愿望清单' do
      user = User.create!(email: 'test@example.com', username: 'test', password: '123456')
      wishlist = user.wishlists.create!(name: '我的清单')
      expect(user.wishlists).to include(wishlist)
    end
  end
end
