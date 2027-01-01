import type { CollectionEntry } from 'astro:content';

const RAW_BASE = import.meta.env.BASE_URL.replace(/\/+$/, '');

/** 给站内路径加 base 前缀，例如 /about/ -> /travel/about/ */
export function withBase(path: string): string {
  if (!path.startsWith('/')) path = '/' + path;
  return RAW_BASE + path;
}

export function fmtDate(d: Date): string {
  return `${d.getFullYear()} 年 ${d.getMonth() + 1} 月 ${d.getDate()} 日`;
}

export function sortPosts(posts: CollectionEntry<'posts'>[]): CollectionEntry<'posts'>[] {
  return [...posts].sort((a, b) => b.data.pubDate.valueOf() - a.data.pubDate.valueOf());
}

export function publishedPosts(posts: CollectionEntry<'posts'>[]): CollectionEntry<'posts'>[] {
  return sortPosts(posts.filter((p) => !p.data.draft));
}
