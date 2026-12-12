import { getCollection } from 'astro:content';

/** Published posts, newest first. Drafts never leave this function. */
export async function publishedPosts() {
  const posts = await getCollection('blog', ({ data }) => !data.draft);
  return posts.sort((a, b) => b.data.date.valueOf() - a.data.date.valueOf());
}
