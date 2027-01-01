// 给 Markdown 正文里的绝对路径（/assets/...、/about/...）自动加上站点 base 前缀，
// 这样文章源文件可以统一写 /assets/images/...，部署在子路径下也能正确显示。
import { visit } from 'unist-util-visit';

export default function remarkBaseUrl(base) {
  const prefix = String(base ?? '').replace(/\/+$/, '');
  return (tree) => {
    visit(tree, (node) => {
      if (node.type !== 'image' && node.type !== 'link') return;
      const url = node.url;
      if (
        typeof url === 'string' &&
        url.startsWith('/') &&
        !url.startsWith('//') &&
        !url.startsWith(prefix + '/')
      ) {
        node.url = prefix + url;
      }
    });
  };
}
