# 路书 · Lhuans 的博客

基于 [Astro](https://astro.build) 的静态博客：Markdown 发文、多套皮肤访客实时切换、RSS 输出，托管在 GitHub Pages，**不需要自己的后台服务器**。

## 本地开发

需要 Node.js 20+ 和 pnpm：

```bash
pnpm install
pnpm run dev        # http://localhost:4321/travel/
```

## 发文章

1. 在 `src/content/posts/` 新建一个 Markdown 文件（如 `my-post.md`）：

   ```markdown
   ---
   title: "文章标题"
   description: "列表页显示的摘要"
   pubDate: 2027-01-01
   tags: ["旅行"]
   ---

   正文用 Markdown 写，图片放 public/assets/images/ 后用 /assets/images/xxx.jpg 引用。
   ```

2. push 到 main，CI 自动构建并发布（也可以先 `pnpm run build` 本地检查）。

不想装本地环境？直接在 github.com 网页上新建/编辑 `src/content/posts/` 里的 md 文件提交，同样会自动发布——仓库就是后台。

## 换皮肤

访客可在导航栏右侧切换皮肤：跟随系统 / 浅色 / 暗色 / 纸质 / 青竹，选择保存在浏览器 localStorage，「跟随系统」会随系统深色模式自动变化。

每套皮肤就是一组 CSS 变量，定义在 `src/styles/themes.css`。想加一套皮肤：照抄一个 `[data-theme="xxx"]` 块改颜色，再到 `src/components/ThemeSwitcher.astro` 的 `THEMES` 里加一项即可。

## 常用改动

- 站名 / 简介 / 作者 / 导航：`src/site.config.ts`
- 关于页内容：`src/pages/about.astro`
- 全站样式：`src/styles/global.css`
- 主题色板：`src/styles/themes.css`
- 2027 元旦攻略的互动图文版：`public/travel-2027.html`（访问 `/travel-2027.html`）

## 部署

推送到 main 后 GitHub Actions 自动构建并发布到 GitHub Pages。站点地址由 `astro.config.mjs` 的 `site` + `base` 决定，当前为 https://lhuans.github.io/travel/ ；以后绑定独立域名时把 `base` 改成空字符串即可。

## 常见问题

- 构建后文章正文是空的？清缓存重试：`rm -rf node_modules/.astro && pnpm run build`。Astro 内容层会按文件 digest 跳过未变化文件的重新渲染，改过插件或配置后可能需要清缓存。
- Markdown 里图片统一写 `/assets/images/xxx.jpg`，构建时会自动加上站点 base 前缀（`src/plugins/remark-base-url.mjs`），不需要手写 `/travel/...`。

## 图片授权

文章图片来自维基共享资源，按各自授权使用，授权表见攻略文章末尾与 `public/travel-2027.html` 页脚。行程与票价为参考估算，请以官方渠道实时信息为准。
