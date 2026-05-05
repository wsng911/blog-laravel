# blog-laravel 标注数据

## 父记录字段

| 字段 | 内容 |
| ----------------- | ------------------------------------------------------------ |
| repo_url | https://github.com/wsng911/blog-laravel |
| repo_type | 私有仓库 |
| language | PHP, HTML |
| tech_stack | PHP, Laravel, SQLite, Bootstrap |
| environment_notes | 功能完整的博客平台，使用官方 PHP 镜像构建，监听 8000 端口，支持文章管理、分类标签、评论、点赞、用户权限，中文界面 |
| task_count | 20 |

---

## 子记录（20条）

| task_index | prompt | difficulty | category | tech_stack | module_tags |
| ---------- | ------------------------------------------------------------ | ---------- | --------------- | ------------------------------ | ----------- |
| 1 | 请分析 blog-laravel 的 MVC 架构：Controllers、Models、Views 目录是如何组织的？Admin 和前台路由是如何分离的？ | 简单 | 代码理解与分析 | Laravel | 项目架构 |
| 2 | 请分析 blog-laravel 的用户认证系统：Laravel 内置的 Auth 是如何配置的？用户注册、登录、密码重置的流程是什么？ | 简单 | 代码理解与分析 | Laravel | 用户认证 |
| 3 | 请为 blog-laravel 添加文章阅读量统计：每次访问文章详情页时增加阅读计数，文章列表显示阅读量，支持按阅读量排序。 | 简单 | 功能迭代 | Laravel | 数据统计 |
| 4 | 请分析 blog-laravel 的 Eloquent 数据模型：Post、Category、Tag、Comment 模型之间的关联关系是什么？多对多关系是如何定义的？ | 简单 | 代码理解与分析 | Laravel | 数据模型 |
| 5 | 请为 blog-laravel 添加文章搜索功能：在导航栏添加搜索框，支持按标题和内容关键词搜索文章，搜索结果分页显示。 | 简单 | 功能迭代 | Laravel | 搜索功能 |
| 6 | 请分析 blog-laravel 的管理员后台：Admin 控制器是如何组织的？管理员权限是如何验证的？后台和前台路由是如何区分的？ | 简单 | 代码理解与分析 | Laravel | 权限管理 |
| 7 | 请为 blog-laravel 添加文章草稿功能：文章可以保存为草稿状态，草稿不在前台显示，作者可以在后台查看和发布草稿。 | 中等 | 功能迭代 | Laravel | 文章管理 |
| 8 | 请分析 blog-laravel 的 Blade 模板系统：layouts 目录中的模板是如何继承的？@section 和 @yield 是如何使用的？ | 简单 | 代码理解与分析 | Laravel | 模板系统 |
| 9 | 请为 blog-laravel 添加文章 RSS 订阅：实现 GET /feed 路由，返回符合 RSS 2.0 标准的订阅源，包含最新20篇文章。 | 中等 | 功能迭代 | Laravel | 订阅功能 |
| 10 | 请分析 blog-laravel 的数据库迁移：migrations 目录中有哪些迁移文件？如何执行迁移和回滚？Seeder 是如何生成测试数据的？ | 简单 | 代码理解与分析 | Laravel | 数据库迁移 |
| 11 | 请为 blog-laravel 添加文章封面图片：文章可以上传封面图片，图片存储在 storage 目录，文章列表和详情页显示封面图。 | 中等 | 功能迭代 | Laravel | 文件上传 |
| 12 | 请分析 blog-laravel 的评论系统：Comment 模型是如何与 Post 和 User 关联的？评论的创建和删除是如何实现的？ | 简单 | 代码理解与分析 | Laravel | 评论系统 |
| 13 | 请为 blog-laravel 添加文章点赞功能：用户可以点赞文章，每个用户只能点赞一次，文章显示点赞数量，支持取消点赞。 | 简单 | 功能迭代 | Laravel | 互动功能 |
| 14 | 请分析 blog-laravel 的路由设计：web.php 中路由是如何组织的？Route::resource 是如何生成 RESTful 路由的？中间件是如何应用的？ | 简单 | 代码理解与分析 | Laravel | 路由设计 |
| 15 | 请为 blog-laravel 添加文章分享功能：生成文章的公开分享链接，访问者无需登录即可查看，分享链接有有效期设置。 | 中等 | 功能迭代 | Laravel | 分享功能 |
| 16 | 请分析 blog-laravel 的多语言支持：lang 目录中的翻译文件是如何组织的？__() 函数是如何工作的？如何切换应用语言？ | 简单 | 代码理解与分析 | Laravel | 国际化 |
| 17 | 请为 blog-laravel 添加文章导出功能：管理员可以将所有文章导出为 JSON 格式，包含文章内容、分类、标签和评论数据。 | 简单 | 功能迭代 | Laravel | 数据导出 |
| 18 | 请分析 blog-laravel 的 SQLite 配置：.env 文件中 DB_CONNECTION=sqlite 是如何配置的？SQLite 数据库文件存储在哪里？ | 简单 | 代码理解与分析 | Laravel | 数据库配置 |
| 19 | 请为 blog-laravel 添加用户个人主页：展示用户发布的文章列表、评论数量、点赞数量，支持查看其他用户的公开信息。 | 简单 | 功能迭代 | Laravel | 用户中心 |
| 20 | 请为 blog-laravel 编写 Docker 部署文档：说明如何构建镜像、运行容器，以及如何持久化 SQLite 数据库和上传的文件。 | 简单 | DevOps / 工程化 | Laravel, Docker | 部署运维 |

---

## 构建与截图命令

**构建截图：**

```bash
cd /path/to/blog-laravel && docker build -t blog-laravel-test .
```

**网页截图：**

```bash
docker run -d -p 8000:8000 --name blog-laravel-test blog-laravel-test && sleep 5 && open http://localhost:8000
```

**清理：**

```bash
docker rm -f blog-laravel-test && docker rmi blog-laravel-test
```
