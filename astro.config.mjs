import { defineConfig } from 'astro/config';
import remarkBaseUrl from './src/plugins/remark-base-url.mjs';

// 部署在 GitHub Pages 自定义域名（根路径）：https://demo.lhuans.xyz
// 注意：GitHub Pages 项目站点绑定自定义域名后，会在域名根路径提供服务（无 /repo 前缀）。
// 如果以后改回 username.github.io/repo 形式的地址，需要加回 base: '/repo'，
// 并在 markdown.remarkPlugins 里给 remarkBaseUrl 传入该前缀（数组形式 [插件, 前缀]）。
export default defineConfig({
  site: 'https://demo.lhuans.xyz',
  markdown: {
    remarkPlugins: [remarkBaseUrl],
  },
});
