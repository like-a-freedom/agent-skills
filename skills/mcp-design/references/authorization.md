# Protected HTTP under MCP 2026-07-28

The [MCP authorization profile](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization) is optional. When used, distinguish the MCP resource server, OAuth authorization server, client and any upstream APIs. Stdio credentials normally come from the launch environment. Skip the HTTP handshake for stdio.

## Discovery

Serve [Protected Resource Metadata](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/authorization-server-discovery) including a nonempty `authorization_servers` list. Support the challenge or well-known publication mechanism. Clients use `WWW-Authenticate`'s `resource_metadata` URL when present, otherwise the specified well-known locations.

Discover authorization server metadata with the standard `oauth-authorization-server` suffix and specified OpenID discovery fallbacks. Match the metadata issuer exactly. Constrain metadata and redirect destinations as untrusted network inputs.

## Registration

For clients supporting all options, [prefer](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/client-registration) existing pre-registration, then supported Client ID Metadata Documents, then supported Dynamic Client Registration (deprecated but available), then manual entry.

During dynamic registration specify the appropriate `application_type`, typically `native` for a CLI and `web` for a remotely hosted web client. Bind credentials to issuer. On issuer change obtain the appropriate registration and never reuse another issuer's credentials.

## Authorization code

Follow the [authorization security requirements](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/security-considerations). Verify PKCE support before proceeding and use S256 when technically capable. Bind the redirect, state and recorded issuer to this transaction.

Compare any returned `iss` exactly before redeeming the code, even when support was not advertised. Reject any mismatch. If the server advertised support, reject a missing issuer too. Send the canonical MCP server URI as `resource` in both authorization and token requests.

## Access

Authenticate every protected HTTP request. Return 401 for a missing or invalid token and 403 for insufficient permissions.

For step-up include the needed scopes in the challenge. Clients request the union of previously requested and newly challenged scopes for this resource, with bounded retries and consent. Avoid asking for `offline_access` as a resource requirement.

Clients seeking refresh tokens should list `refresh_token` in `grant_types`, protect tokens and handle non-issuance.

## Proxy

Check token issuer, intended audience, expiry and scopes. Never forward the incoming bearer token to an upstream API. Keep separate upstream credentials and consent per user and authorized client. Bind callback state to that transaction.

Verify authorization before reusing a stored grant. Reject wrong audience, expired or revoked authority, changed tenant and cross-principal handle use. Do not expose tokens to the model.
