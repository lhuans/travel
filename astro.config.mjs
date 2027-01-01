import { defineConfig } from 'astro/config';
import remarkBaseUrl from './src/plugins/remark-base-url.mjs';

// 部署在 GitHub Pages 项目页：https://lhuans.github.io/travel/
// 如果以后绑定独立域名或部署到根路径，把 base 改成 '' 即可。
const BASE = '/travel';

export default defineConfig({
  site: 'https://lhuans.github.io',
  base: BASE,
  markdown: {
    // 数组形式 [插件, 参数]：unified 会用 BASE 调用工厂函数
    remarkPlugins: [[remarkBaseUrl, BASE]],
  },
});
