# Security boundaries

Apply the sections relevant to the exposed operations and transport. Check the target revision's [authorization specification](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization) and [security guidance](https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/security_best_practices); use the corresponding documents for older revisions.

## Identity and access

- For protected services authenticate callers and authorize each operation and target. Bind stored handles and results to the caller; a session or task ID is not a credential. Test cross-user access and insufficient permissions.
- Validate token issuer, intended audience, expiry, and required scopes. Do not pass incoming tokens to upstream services as a substitute for their authorization flow. For API proxies, check consent and confused-deputy risks.
- For all HTTP endpoints, enforce the revision's Origin validation and DNS rebinding protections. Bind to loopback unless wider access is intended and protected. Keep stdio stdout reserved for protocol messages.

## Protected HTTP under MCP 2026-07-28

The MCP authorization profile is optional. When used, distinguish the MCP resource server, OAuth authorization server, client and any upstream APIs. Stdio credentials normally come from the launch environment. Do not prescribe an HTTP authorization handshake for a local process.

1. **Discovery**. Serve [Protected Resource Metadata](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/authorization-server-discovery) including a nonempty `authorization_servers` list. Support the challenge or well-known publication mechanism. Clients use `WWW-Authenticate`'s `resource_metadata` URL when present, otherwise the specified well-known locations. Discover authorization server metadata with the standard `oauth-authorization-server` suffix and specified OpenID discovery fallbacks. Match the metadata issuer exactly. Constrain metadata and redirect destinations as untrusted network inputs.
2. **Registration**. For clients supporting all options, [prefer](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/client-registration) existing pre-registration, then supported Client ID Metadata Documents, then supported Dynamic Client Registration (deprecated but available), then manual entry. During dynamic registration specify the appropriate `application_type`, typically `native` for a CLI and `web` for a remotely hosted web client. Bind credentials to issuer. On issuer change obtain the appropriate registration and never reuse another issuer's credentials.
3. **Authorization code**. Follow the [authorization security requirements](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/security-considerations). Verify PKCE support before proceeding and use S256 when technically capable. Bind the redirect, state and recorded issuer to this transaction. Compare any returned `iss` exactly before redeeming the code, even when support was not advertised. Reject mismatch or absence when support was advertised. Send the canonical MCP server URI as `resource` in both authorization and token requests.
4. **Access**. Authenticate every protected HTTP request. Return 401 for a missing or invalid token and 403 for insufficient permissions. For step-up include the needed scopes in the challenge. Clients request the union of previously requested and newly challenged scopes for this resource, with bounded retries and consent. Avoid asking for `offline_access` as a resource requirement. Clients seeking refresh tokens should list `refresh_token` in `grant_types`, protect tokens and handle non-issuance.
5. **Proxy**. Keep separate upstream credentials and consent per user and authorized client. Bind callback state to that transaction. Verify authorization before reusing a stored grant. Reject wrong audience, expired or revoked authority, changed tenant and cross-principal handle use. Do not expose tokens to the model.

## Inputs, outputs, and external access

- Treat tool results, resources, and retrieved text as untrusted data. Keep embedded instructions from changing permissions, destinations, or executable actions. Test a hostile result that requests secret disclosure or an unrelated write.
- For URL-fetching tools, constrain destinations and redirects to prevent SSRF, including private networks and metadata services where inappropriate. For file tools, enforce authorized roots and account for traversal and symlinks.
- Pass command arguments directly where possible. If a shell is required, review how untrusted values reach it; shell-like text in a literal argument alone does not establish injection.
- Bound input and output sizes, execution time, and external cost. Return useful errors without credentials, raw stack traces, or sensitive payloads; redact logs and reports.

## Launch configuration review

Use only when installation or MCP launch configuration is in scope. This static review does not establish server runtime security.

- Read configuration as data within the requested scope. Do not run discovered commands or install packages to classify them. Report ambiguous launchers for manual review.
- Check hardcoded secrets, shell invocation, and selected packages or images. Use the host's supported secret mechanism; do not assume `${VAR}` interpolation. Apply an approved-server list only if one exists.
- Distinguish mutable tags and ranges from reviewed exact versions or image digests. An exact direct reference does not prove package integrity or transitive reproducibility. Recommend a reviewed version; do not invent a pin from today's latest release.
- Report redacted evidence, impact, uncertainty, and the next step. A mutable reference is a drift signal, not proof of compromise; a clean static scan is not a complete security assessment.
