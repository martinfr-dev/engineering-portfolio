import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

/** The only tags a post may use. A typo fails the build. */
export const TAGS = [
  'formal-verification',
  'post-quantum',
  'blockchain',
  'software-engineering',
  'ai',
] as const;

const blog = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/blog' }),
  schema: z.object({
    title: z.string(),
    description: z.string().max(160),
    date: z.coerce.date(),
    tags: z.array(z.enum(TAGS)).min(1),
    draft: z.boolean().default(false),
  }),
});

export const collections = { blog };
