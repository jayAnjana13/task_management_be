import { cache } from '../database';

// Key prefixes written by cacheMiddleware in the route files
const RESOURCE_PATTERNS = {
  tasks: ['tasks:*'],
  projects: ['projects:*', 'admin:projects:*'],
  users: ['users:*'],
  chat: ['chat:*', 'admin:chat:*'],
} as const;

export type CacheResource = keyof typeof RESOURCE_PATTERNS;

// Cached responses are keyed per user and embed related data
export async function invalidateCachedResources(...resources: CacheResource[]): Promise<void> {
  const patterns = new Set(resources.flatMap((resource) => RESOURCE_PATTERNS[resource]));
  await Promise.all([...patterns].map((pattern) => cache.delByPattern(pattern)));
}
