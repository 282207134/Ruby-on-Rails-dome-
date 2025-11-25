# 数据库种子文件
# 用于创建测试数据

# 创建测试用户
puts '正在创建测试用户...'
user1 = User.create!(
  email: 'alice@example.com',
  username: 'alice',
  password: '123456',
  phone: '13800138000',
  address: '北京市朝阳区'
)

user2 = User.create!(
  email: 'bob@example.com',
  username: 'bob',
  password: '123456',
  phone: '13900139000',
  address: '上海市浦东新区'
)

puts "创建了 #{User.count} 个用户"

# 创建测试店铺
puts '正在创建测试店铺...'
store1 = user1.stores.create!(
  name: '极客科技店',
  description: '专注于科技产品和智能设备',
  status: 'published'
)

store2 = user2.stores.create!(
  name: '时尚服装店',
  description: '提供各类时尚服饰',
  status: 'published'
)

puts "创建了 #{Store.count} 个店铺"

# 创建测试商品
puts '正在创建测试商品...'
store1.products.create!([
  {
    name: '智能手表',
    description: '支持健康监测和消息提醒',
    price: 999.00,
    stock: 50,
    status: 'available'
  },
  {
    name: '无线耳机',
    description: '降噪功能，续航24小时',
    price: 599.00,
    stock: 100,
    status: 'available'
  },
  {
    name: '机械键盘',
    description: '青轴机械键盘，RGB背光',
    price: 499.00,
    stock: 30,
    status: 'available'
  }
])

store2.products.create!([
  {
    name: 'T恤',
    description: '纯棉舒适T恤',
    price: 99.00,
    stock: 200,
    status: 'available'
  },
  {
    name: '牛仔裤',
    description: '修身牛仔裤',
    price: 299.00,
    stock: 150,
    status: 'available'
  }
])

puts "创建了 #{Product.count} 个商品"

# 创建测试愿望清单
puts '正在创建测试愿望清单...'
wishlist1 = user1.wishlists.create!(
  name: '618购物清单',
  description: '618优惠季想买的好物'
)

wishlist2 = user2.wishlists.create!(
  name: '电子产品清单',
  description: '想要的电子产品'
)

# 添加商品到愿望清单
wishlist2.add_product(Product.find_by(name: '智能手表'), note: '最新款', priority: 10)
wishlist2.add_product(Product.find_by(name: '无线耳机'), note: '黑色', priority: 5)

puts "创建了 #{Wishlist.count} 个愿望清单"
puts "数据初始化完成！"
puts "\n测试账号："
puts "用户1: alice@example.com / 123456"
puts "用户2: bob@example.com / 123456"
