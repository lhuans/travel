import rss from '@astrojs/rss';
import { getCollection } from 'astro:content';
import { SITE } from '../site.config';
import { publishedPosts, withBase } from '../utils';

export async function GET(context) {
  const posts = publishedPosts(await getCollection('posts'));
  return rss({
    title: SITE.fullName,
    description: SITE.description,
    site: context.site,
    items: posts.map((post) => ({
      title: post.data.title,
      pubDate: post.data.pubDate,
      description: post.data.description,
      link: withBase(`/posts/${post.id}/`),
    })),
    customData: '<language>zh-CN</language>',
  });
}
