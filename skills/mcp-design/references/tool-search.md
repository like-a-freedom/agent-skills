# Tool search and context cost

Tool search and deferred loading depend on the host. Measure discovery success, context tokens and extra calls on representative tasks in each host. Keep names and descriptions searchable. Report token savings only when measured.

Prefer host-native deferred loading. A server-local index cannot see other servers by default. A generic proxy can hide operations from approval policies.

If a host needs server-side search, make it opt-in. Separate execution proxies by risk, such as read, write and delete. Authorize each tool on the server.
