import rss from '@astrojs/rss';
import type { APIContext } from 'astro';
import { publishedPosts } from '../posts';
import { url } from '../paths';

export async function GET(context: APIContext) {
  const posts = await publishedPosts();
  return rss({
    title: 'Martín Rouaux',
    description: 'Formal verification, post-quantum security, blockchain and software engineering.',
    site: new URL(import.meta.env.BASE_URL, context.site),
    items: posts.map((post) => ({
      title: post.data.title,
      description: post.data.description,
      pubDate: post.data.date,
      link: url(`blog/${post.id}/`),
    })),
  });
}
