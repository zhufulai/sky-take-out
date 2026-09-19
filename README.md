# 苍穹外卖（Sky Takeout）

> 基于 Spring Boot + Vue + 微信小程序的外卖点餐全栈系统

## 📖 项目简介

苍穹外卖是一套完整的外卖点餐管理系统，包含**管理端**（商家后台）、**用户端**（微信小程序）和**后端服务**三大部分，涵盖了外卖业务从菜单管理、订单处理、支付结算到数据统计的完整流程。

## 🏗️ 系统架构

```
┌─────────────────┐     ┌─────────────────┐
│  管理端 (Vue 2)  │     │  用户端 (微信小程序) │
│  Element UI      │     │  uni-app          │
└────────┬────────┘     └────────┬────────┘
         │ Nginx (:80)           │
         │  /api/ → /admin/      │  /user/
         ▼                       ▼
┌──────────────────────────────────────────┐
│          Spring Boot 后端 (:8080)         │
│  ┌─────────────────────────────────────┐ │
│  │  Controller → Service → Mapper      │ │
│  │  (AOP自动填充 / JWT认证拦截)          │ │
│  └─────────────────────────────────────┘ │
└──────┬──────────┬──────────┬─────────────┘
       │          │          │
       ▼          ▼          ▼
   MySQL 8.0   Redis     阿里云OSS
  (业务数据)  (缓存/状态)  (文件存储)
                         微信支付API
                         百度地图API
```

## 🛠️ 技术栈

### 后端

| 技术 | 说明 |
|------|------|
| **Spring Boot 2.7.3** | 核心框架 |
| **MyBatis** | ORM 持久层框架 |
| **MySQL 8.0** | 关系型数据库 |
| **Redis** | 缓存（菜品/套餐缓存、店铺营业状态） |
| **Spring Cache** | 套餐数据缓存注解 |
| **Spring WebSocket** | 实时订单推送通知 |
| **JWT (jjwt)** | 员工端 + 用户端双 Token 认证 |
| **阿里云 OSS** | 文件/图片存储 |
| **微信支付 APIv3** | 在线支付（JSAPI + 退款） |
| **百度地图 API** | 地理编码 / 配送范围计算 |
| **Druid** | 数据库连接池 |
| **PageHelper** | MyBatis 分页插件 |
| **Knife4j** | API 接口文档（Swagger 增强） |
| **Apache POI** | Excel 报表导出 |
| **AOP** | 自动填充创建/更新时间和操作人 |

### 前端 — 管理端

| 技术 | 说明 |
|------|------|
| **Vue 2.6 + TypeScript** | 前端框架 |
| **Element UI 2.12** | UI 组件库 |
| **Vuex** | 状态管理 |
| **Vue Router** | 前端路由 |
| **Axios** | HTTP 请求 |
| **ECharts 5.3** | 数据可视化图表 |
| **vue-area-linkage** | 省市区联动选择器 |
| **Nginx 1.20** | 反向代理 & 静态资源服务 |

### 前端 — 用户端

| 技术 | 说明 |
|------|------|
| **微信小程序** | 客户端平台 |
| **uni-app** | 跨平台小程序框架 |

## 📁 项目结构

```
sky-take-out/
├── pom.xml                          # Maven 父工程 POM
├── sky_take_out.sql                 # 数据库初始化脚本（11张表 + 种子数据）
│
├── sky-common/                      # 公共模块 — 工具类、常量、异常、配置属性
│   └── src/main/java/com/sky/
│       ├── constant/                # 常量类（消息、状态、密码、JWT、自动填充）
│       ├── context/                 # ThreadLocal 上下文（存储当前用户/员工 ID）
│       ├── enumeration/             # 枚举（操作类型：INSERT / UPDATE）
│       ├── exception/               # 自定义异常体系（12 个业务异常类）
│       ├── json/                    # Jackson 自定义序列化（日期时间格式）
│       ├── properties/              # 配置属性类（JWT、阿里OSS、微信）
│       ├── result/                  # 统一响应封装（Result<T>、PageResult）
│       └── utils/                   # 工具类（JWT、阿里OSS上传、HTTP客户端、微信支付）
│
├── sky-pojo/                        # 数据模型模块 — DTO / Entity / VO
│   └── src/main/java/com/sky/
│       ├── dto/                     # 数据传输对象（21 个，用于接收请求参数）
│       ├── entity/                  # 实体类（11 个，对应数据库表）
│       └── vo/                      # 视图对象（17 个，用于返回前端数据）
│
├── sky-server/                      # 服务端模块 — 核心业务逻辑
│   └── src/main/
│       ├── java/com/sky/
│       │   ├── annotation/          # 自定义注解（@AutoFill）
│       │   ├── aspect/              # AOP 切面（自动填充审计字段）
│       │   ├── config/              # 配置类（WebMvc、WebSocket、OSS、Redis）
│       │   ├── controller/
│       │   │   ├── admin/           # 管理端接口（10 个 Controller）
│       │   │   ├── user/            # 用户端接口（8 个 Controller）
│       │   │   └── nofity/          # 微信支付回调通知
│       │   ├── interceptor/         # JWT 认证拦截器（员工 + 用户）
│       │   ├── mapper/              # MyBatis Mapper 接口（11 个）
│       │   ├── service/             # 业务服务层（10 个接口 + 10 个实现）
│       │   └── websocket/           # WebSocket 服务端（订单实时通知）
│       └── resources/
│           ├── application.yml      # 主配置文件
│           ├── application-dev.yml  # 开发环境配置
│           ├── mapper/              # MyBatis XML 映射文件（11 个）
│           └── template/            # Excel 报表模板
│
├── front/
│   ├── project-sky-admin-vue-ts/    # 管理端前端源码（Vue 2 + TypeScript）
│   └── nginx-1.20.2-sky-take-out/   # Nginx（已配置反向代理）
│
└── 客户端/
    └── mp-weixin/                   # 微信小程序源码（uni-app）
```

## 🗄️ 数据库设计

数据库名：`sky_take_out`，共 **11 张表**：

### 核心表结构

| 表名 | 说明 | 核心字段 |
|------|------|----------|
| `employee` | 员工信息 | username, password(MD5), status, phone |
| `category` | 分类（菜品/套餐） | type(1=菜品 2=套餐), name, sort, status |
| `dish` | 菜品 | name, category_id, price, image, status |
| `dish_flavor` | 菜品口味 | dish_id, name(辣度/温度), value(JSON) |
| `setmeal` | 套餐 | name, category_id, price, image, status |
| `setmeal_dish` | 套餐-菜品关系 | setmeal_id, dish_id, copies |
| `user` | C 端用户 | openid(微信), name, phone |
| `address_book` | 收货地址 | user_id, consignee, phone, detail, is_default |
| `shopping_cart` | 购物车 | user_id, dish_id/setmeal_id, number, amount |
| `orders` | 订单 | number, status, user_id, amount, pay_method, pay_status |
| `order_detail` | 订单明细 | order_id, dish_id/setmeal_id, number, amount |

### 订单状态流转

```
1-待付款 → 2-待接单 → 3-已接单 → 4-配送中 → 5-已完成
    ↓         ↓
    └─→ 6-已取消 ←─┘（已支付的订单取消会自动退款）
```

### ER 关系概览

```
category ──1:N──→ dish ──1:N──→ dish_flavor
category ──1:N──→ setmeal ──M:N──→ dish (via setmeal_dish)
user ──1:N──→ address_book
user ──1:N──→ shopping_cart (dish_id 或 setmeal_id)
user ──1:N──→ orders ──1:N──→ order_detail
address_book ──1:N──→ orders
```

## 🚀 快速开始

### 环境要求

- **JDK 17+**
- **Maven 3.6+**
- **MySQL 8.0**
- **Redis 6.0+**
- **Node.js 14+**（前端构建）
- **微信开发者工具**（小程序调试）

### 1. 数据库初始化

```bash
# 创建数据库并导入数据
mysql -u root -p < sky_take_out.sql
```

### 2. 配置环境变量

需要配置以下环境变量（用于阿里云 OSS 和微信接口）：

```bash
# 阿里云 OSS
export ALI_OSS_ACCESS_KEY_ID=your_access_key_id
export ALI_OSS_ACCESS_KEY_SECRET=your_access_key_secret

# 微信小程序 & 微信支付
export WECHAT_APP_ID=your_appid
export WECHAT_SECRET=your_secret
export WECHAT_MCHID=your_mchid
export WECHAT_MCHSERIALNO=your_serial_no
export WECHAT_PRIVATEKEYFILEPATH=your_private_key_path
export WECHAT_APIV3KEY=your_apiv3_key
export WECHAT_WECHATPAYCERTFILEPATH=your_cert_path
export WECHAT_NOTIFYURL=your_notify_url
export WECHAT_REFUNDNOTIFYURL=your_refund_notify_url
```

或修改 `application-dev.yml` 中的配置项直接填入值。

### 3. 启动后端服务

```bash
# 在项目根目录
cd sky-server
mvn spring-boot:run
```

后端默认运行在 `http://localhost:8080`。

### 4. 启动管理端前端

```bash
cd front/project-sky-admin-vue-ts
npm install
npm run serve
```

开发模式下前端通过 `http://localhost:8081` 访问，API 请求代理到后端 8080 端口。

### 5. 配置 Nginx（生产环境）

将前端构建产物放入 `front/nginx-1.20.2-sky-take-out/html/sky/` 目录，启动 Nginx：

```bash
cd front/nginx-1.20.2-sky-take-out
nginx.exe
```

Nginx 代理规则：
- `/api/` → `http://localhost:8080/admin/`（管理端接口）
- `/user/` → `http://localhost:8080/user/`（用户端接口）
- `/ws/` → `http://localhost:8080/ws/`（WebSocket）

### 6. 微信小程序

使用**微信开发者工具**导入 `客户端/mp-weixin` 目录，配置后端接口地址即可运行。

## 🔑 默认账号

| 角色 | 用户名 | 密码 |
|------|--------|------|
| 管理员 | admin | 123456 |
| 员工 | zhufulai | 123456 |
| 测试用户 | — | 微信登录自动注册（测试用固定 openid: 999999） |

## 📋 功能模块

### 管理端（商家后台）

| 模块 | 功能 |
|------|------|
| **🏠 工作台** | 今日营业额、订单完成率、新增用户、今日订单概览、菜品/套餐概览 |
| **📊 数据统计** | 营业额统计、用户增长统计、订单统计、销量 Top10、Excel 报表导出 |
| **📦 订单管理** | 订单搜索（按编号/手机/状态/时间）、接单、拒单、取消、配送、完成 |
| **🍱 套餐管理** | 套餐增删改查、上下架、批量删除 |
| **🥘 菜品管理** | 菜品增删改查（含口味）、上下架、批量删除 |
| **📂 分类管理** | 菜品/套餐分类的增删改查、上下架 |
| **👤 员工管理** | 员工增删改查、启用/禁用账户、修改密码 |
| **🔔 实时通知** | WebSocket 推送新订单提醒，客户催单通知 |

### 用户端（微信小程序）

| 模块 | 功能 |
|------|------|
| **菜单浏览** | 按分类浏览菜品/套餐，查看口味规格，图片展示 |
| **购物车** | 添加/减少/清空购物车，数量统计，价格汇总 |
| **下单结算** | 选择收货地址、填写备注、餐具数量、微信支付 |
| **订单管理** | 订单历史、订单详情、订单状态追踪 |
| **再来一单** | 快速复制历史订单到购物车 |
| **地址管理** | 收货地址增删改、省市区选择、设置默认地址 |
| **催单提醒** | 向商家发送催单通知 |

## 🔧 核心设计亮点

### 1. 双端 JWT 认证

员工端和用户端使用**不同的密钥和 Token 名称**，通过独立的拦截器分别校验：

```
员工端：Header "token"     → 密钥 "itcast"  → Claims 中取 empId
用户端：Header "authentication" → 密钥 "itheima" → Claims 中取 userId
```

### 2. AOP 自动填充审计字段

通过自定义 `@AutoFill` 注解 + AOP 切面，在 Mapper 方法执行前利用反射自动设置：

- **INSERT**：`create_time`、`update_time`、`create_user`、`update_user`
- **UPDATE**：`update_time`、`update_user`

### 3. 多级缓存策略

- **菜品缓存**：使用 `RedisTemplate` 手动管理，Key 为 `dish_{categoryId}`
- **套餐缓存**：使用 Spring `@Cacheable`/`@CacheEvict` 注解，CacheName 为 `setmealCache`
- **店铺状态**：存储在 Redis 中，Key 为 `SHOP_STATUS`

### 4. 实时推送通知

通过 WebSocket（`/ws/{sid}`）实现：
- 客户下单后自动推送通知到管理端（类型 1：来单提醒）
- 客户催单时推送提醒（类型 2：催单提醒）

### 5. 完整的订单生命周期管理

涵盖：下单 → 支付 → 接单 → 配送 → 完成，以及拒单/取消时的自动退款处理。

## 🌐 API 接口概览

### 管理端接口（`/admin/`）

| 模块 | 路径前缀 | 接口数 |
|------|----------|--------|
| 员工管理 | `/admin/employee` | 7 |
| 分类管理 | `/admin/category` | 6 |
| 菜品管理 | `/admin/dish` | 7 |
| 套餐管理 | `/admin/setmeal` | 6 |
| 订单管理 | `/admin/order` | 8 |
| 文件上传 | `/admin/common` | 1 |
| 店铺管理 | `/admin/shop` | 2 |
| 工作台   | `/admin/workspace` | 4 |
| 数据统计 | `/admin/report` | 5 |

### 用户端接口（`/user/`）

| 模块 | 路径前缀 | 接口数 |
|------|----------|--------|
| 用户登录 | `/user/user` | 1 |
| 分类查询 | `/user/category` | 1 |
| 菜品浏览 | `/user/dish` | 1 |
| 套餐浏览 | `/user/setmeal` | 2 |
| 购物车   | `/user/shoppingCart` | 4 |
| 地址管理 | `/user/addressBook` | 7 |
| 订单管理 | `/user/order` | 7 |
| 店铺信息 | `/user/shop` | 2 |

### 支付回调

| 模块 | 路径前缀 | 接口数 |
|------|----------|--------|
| 微信支付回调 | `/notify` | 1 |

**共计 64 个 API 接口。**

## 📄 许可证

本项目仅供学习交流使用。
