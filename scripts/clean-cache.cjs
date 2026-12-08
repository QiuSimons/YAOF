// Keep the most recently saved IB archive for each platform and Git ref.
module.exports = async ({ github, context, core }) => {
  const repository = { owner: context.repo.owner, repo: context.repo.repo };
  const caches = await github.paginate(github.rest.actions.getActionsCacheList, {
    ...repository, per_page: 100, sort: "created_at", direction: "desc",
  });
  const groups = new Map();
  for (const cache of caches) {
    const match = /^(ib-v1-Linux-X64-(?:x86-64|rockchip-armv8))-/.exec(cache.key);
    if (!match) continue;
    const group = JSON.stringify([cache.ref, match[1]]);
    if (!groups.has(group)) groups.set(group, []);
    groups.get(group).push(cache);
  }
  for (const entries of groups.values()) {
    entries.sort((a, b) => b.created_at.localeCompare(a.created_at) || b.id - a.id);
    core.info(`Keeping ${entries[0].key} (${entries[0].ref}, id=${entries[0].id})`);
    for (const cache of entries.slice(1)) {
      core.info(`Deleting ${cache.key} (${cache.ref}, id=${cache.id})`);
      try {
        await github.rest.actions.deleteActionsCacheById({ ...repository, cache_id: cache.id });
      } catch (error) {
        // Another run or GitHub eviction may already have removed this snapshot entry.
        if (error.status !== 404) throw error;
      }
    }
  }
};
