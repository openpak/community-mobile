// Run with Node 22+ inside the isolated Fluxer container. Never follow sign-in
// redirects or print state, binding, credentials or other response bodies.
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';

const base = 'http://127.0.0.1:8080';
const origin = 'https://community.openpak.org';
const deadline = AbortSignal.timeout(15000);
async function request(path, options = {}) {
  const response = await fetch(base + path, {redirect:'error', signal:deadline, ...options});
  assert.equal(response.status, 200, path);
  return response;
}
const web = await request('/');
assert.match(web.headers.get('content-type'), /text\/html/);
const html = await web.text();
const product = 'OpenPak Community';
const icon = 'https://openpak.org/static/clients/openpak-community.png';
assert.ok(html.includes('name="apple-mobile-web-app-title" content="' + product + '"'));
assert.ok(html.includes('rel="apple-touch-icon"') && html.includes(icon));
const manifest = await (await request('/manifest.json')).json();
assert.equal(manifest.name, product);
assert.equal(manifest.short_name, product);
assert.equal(manifest.display, 'standalone');
assert.equal(manifest.start_url, '/app');
assert.ok(manifest.icons.some(i => i.src === icon));
assert.match((await request('/app')).headers.get('content-type'), /text\/html/);
console.log('PASS home screen metadata and standalone launch page');
for (const path of ['/.well-known/fluxer','/api/v1/.well-known/fluxer']) {
  const data = await (await request(path)).json();
  assert.equal(data.app_public.branding.product_name, product);
  assert.equal(data.api_code_version, 1);
  assert.equal(data.endpoints.api, origin + '/api');
  assert.equal(data.endpoints.api_client, origin + '/api');
  assert.equal(data.endpoints.webapp, origin);
  assert.equal(data.endpoints.gateway, 'wss://community.openpak.org/gateway');
  assert.equal(data.features.self_hosted, true);
  assert.equal(data.registration.mode, 'closed');
  assert.equal(data.community.single_community, true);
  assert.equal(data.community.direct_messages_disabled, false);
  assert.equal(data.community.friends_disabled, false);
  assert.equal(data.sso.enabled, true);
  assert.equal(data.sso.enforced, true);
  assert.equal(data.sso.display_name, 'OpenPak');
}
console.log('PASS web, discovery, closed registration, one community, DMs and friends');

for (const path of ['/api/v1/users/@me', '/api/v1/users/@me/channels']) {
  const res = await fetch(base + path, {redirect:'error', signal:deadline});
  assert.equal(res.status, 401, path);
}
console.log('PASS anonymous profile and DM list denied');

// Follow the deployed integrity chain for the pinned Fluxer callback chunk.
async function asset(path, integrity) {
  const data = await (await request(path)).text();
  assert.equal('sha384-' + createHash('sha384').update(data).digest('base64'), integrity);
  return data;
}
const callbackPage = await (await request('/auth/sso/callback')).text();
const loaderTag = callbackPage.match(/integrity="(sha384-[^"]+)" src="(\/assets\/[a-f0-9]+\.js)"/g);
assert.ok(loaderTag);
let checked = false;
for (const tag of loaderTag) {
  const [, integrity, , src] = tag.split('"');
  const loader = await asset(src, integrity);
  const route = loader.match(/7163===s\)return"(assets\/[a-f0-9]+\.js)"/);
  if (!route) continue;
  const hash = loader.match(/7163:"(sha384-[^"]+)"/);
  assert.ok(hash);
  const script = await asset('/' + route[1], hash[1]);
  assert.ok(script.includes('org.openpak.community://auth/sso/callback'));
  assert.ok(!script.includes('fluxer://auth/sso/callback'));
  checked = true;
  break;
}
assert.ok(checked, 'Community callback script unavailable');
const legacy = await fetch(base + '/api/v1/auth/sso/start', {
  method:'POST', headers:{'Content-Type':'application/json'},
  body:JSON.stringify({redirect_uri:'fluxer://auth/sso/callback'}),
  redirect:'error', signal:deadline,
});
assert.equal(legacy.status, 400);
console.log('PASS served callback assets, integrity and rejection of the stock scheme');

const start = await (await request('/api/v1/auth/sso/start', {
  method:'POST', headers:{'Content-Type':'application/json'},
  body:JSON.stringify({redirect_uri:'org.openpak.community://auth/sso/callback'}),
})).json();
const auth = new URL(start.authorization_url);
assert.equal(auth.origin, 'https://openpak.org');
assert.equal(auth.pathname, '/account/oidc/authorize');
assert.equal(auth.searchParams.get('redirect_uri'), origin + '/auth/sso/callback');
assert.equal(auth.searchParams.get('client_id'), 'fluxer');
assert.equal(auth.searchParams.get('code_challenge_method'), 'S256');
assert.ok(auth.searchParams.get('code_challenge'));
assert.ok(start.client_binding && start.state && start.state === auth.searchParams.get('state'));
console.log('PASS mobile sign-in initiation, callback, client binding and PKCE');

await new Promise((resolve, reject) => {
  const ws = new WebSocket('ws://127.0.0.1:8080/gateway?v=1&encoding=json');
  const timeout = setTimeout(() => { ws.close(); reject(Error('Gateway timeout')); }, 8000);
  ws.onerror = () => reject(Error('Gateway failed'));
  ws.onmessage = ({data}) => {
    try {
      assert.equal(JSON.parse(data).op, 10);
      resolve();
    } catch (error) { reject(error); }
    finally { clearTimeout(timeout); ws.close(); }
  };
});
console.log('PASS gateway hello');
