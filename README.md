# Amber · a universe

一个由点组成的个人宇宙：人像 → 星系 → 星星 → 光 → 记录，加上随时放飞的念头（飞鸟）。

- 代码：这个文件夹（放在 GitHub 上）
- 数据：Supabase（免费版）
- 网站：GitHub Pages（免费）

整个过程大约 20 分钟，只需要做一次。

---

## 1. 建一个 Supabase 项目

1. 打开 supabase.com，用 GitHub 账号登录。
2. 点 **New project**：名字随便（例如 `universe`），设一个数据库密码（存好，以后基本用不到），Region 选 **East US**。
3. 等一两分钟，项目建好。

## 2. 建数据库（复制粘贴一次）

1. 左侧点 **SQL Editor** → **New query**。
2. 打开本文件夹里的 `supabase/schema.sql`，全部复制进去。
3. 点 **Run**（邮箱已经填好了），看到 `Success` 就好。

这一步建好了：你的私人宇宙、访客能看到的公开副本、存照片和文件的空间，以及"只有你能编辑"的规则。

## 3. config.js（已经填好，跳过）

1. 在 Supabase 左侧点 **Project Settings → API**（或 **Data API**）。
2. 复制 **Project URL** 和 **anon public** key。
3. 打开本文件夹的 `config.js`，填进去：

```js
window.UNIVERSE_CONFIG = {
  supabaseUrl: 'https://你的项目.supabase.co',
  supabaseAnonKey: '很长的一串 anon key',
  ownerEmail: '你的邮箱'
};
```

anon key 本来就是公开用的，安全靠第 2 步的规则保证，放进公开仓库没有问题。**不要**把 `service_role` key 放进来。

## 4. 放到 GitHub 并发布

1. 在 github.com 新建仓库，例如 `universe`，选 **Public**（免费的 GitHub Pages 需要公开仓库；只有代码公开，你的私人内容在 Supabase 里）。
2. 点 **uploading an existing file**，把本文件夹里的所有文件和文件夹拖进去（包括 `.github`、`supabase`），点 **Commit changes**。
3. 仓库 **Settings → Pages**：Source 选 **Deploy from a branch**，Branch 选 `main` / `(root)`，保存。
4. 一两分钟后，网址会出现在同一页：`https://你的用户名.github.io/universe/`。

## 5. 让登录链接跳回你的网站

1. Supabase 左侧 **Authentication → URL Configuration**。
2. **Site URL** 填上一步的网址。**Redirect URLs** 也加上同一个网址。
3. 保存。

## 6. 第一次登录

1. 打开你的网站，右上角点 **Sign in**，输入第 2 步填的邮箱，点 **Send me a link**。
2. 去邮箱，用同一台设备打开链接，就回到网站，并且可以编辑了。
3. 登录成功后，建议在 Supabase **Authentication → Sign In / Providers** 关掉 **Allow new users to sign up**，这样别人不能注册账号。

## 7. 防止免费项目被暂停（可选，推荐）

免费的 Supabase 项目一周没人访问会暂停。仓库里已经放好了一个每 3 天自动访问一次的任务：

1. 仓库 **Settings → Secrets and variables → Actions → New repository secret**。
2. 加两个：`SUPABASE_URL`（Project URL）和 `SUPABASE_ANON_KEY`（anon key）。
3. 在 **Actions** 页面打开 "Keep Supabase awake"，点 **Run workflow** 试一次。

---

## 谁能看到什么

| | 你（登录后） | 访客 |
|---|---|---|
| 人像、星系、星星、光的名字 | ✓ | ✓ |
| 记录 | 全部 | 只有标为 **Visible in the sky** 的 |
| 飞鸟 | ✓ | ✗ |
| 编辑、上传、删除 | ✓ | ✗ |

照片和文件存在 Supabase 的公开存储里，每个文件名都是一长串随机字符，别人猜不到；但如果你把某张私密照片的链接发给别人，对方能打开。

## 以后改设计

改 `index.html` 后，在 GitHub 仓库里点文件 → 编辑（或重新上传），几分钟后网站自动更新。你的内容在 Supabase 里，不受影响。

如果在 claude.ai 设置里连接了 GitHub，以后可以直接让 Claude 改代码、推送到这个仓库。
