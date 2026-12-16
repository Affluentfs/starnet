// LINX (linx-main): the desk spoken-reply addendum reaches desk COMMS voice turns only, once.
'use strict';
const test = require('node:test');
const assert = require('node:assert');
const v = require('../sidecar/remote/voice-style.js');

test('desk COMMS voice turn gets the addendum once', () => {
  const s = v.deskVoiceSystem({ voiceTurn: true, paneClient: 'comms', system: 'SYS' });
  assert.ok(s.startsWith('SYS\n\nSPOKEN TURN:'));
  assert.strictEqual(v.deskVoiceSystem({ voiceTurn: true, paneClient: 'comms', system: s }), s);
});

test('marker strings are pinned', () => {
  assert.ok(v.DESK_VOICE.startsWith('SPOKEN TURN:'));
  assert.ok(v.VOICE_SURFACE.startsWith('VOICE-ONLY DEVICE:'));
});

test('a Telegram voice note (no paneClient) is untouched', () => {
  assert.strictEqual(v.deskVoiceSystem({ voiceTurn: true, system: 'SYS' }), 'SYS');
});

test('typed turns and terminal turns are untouched', () => {
  assert.strictEqual(v.deskVoiceSystem({ paneClient: 'comms', system: 'SYS' }), 'SYS');
  assert.strictEqual(v.deskVoiceSystem({ voiceTurn: true, paneClient: 'terminal', system: 'SYS' }), 'SYS');
});

test('a device run that already has the device addendum is not stacked', () => {
  const dev = v.withVoiceStyle('SYS');
  assert.strictEqual(v.deskVoiceSystem({ voiceTurn: true, paneClient: 'comms', system: dev }), dev);
});

test('no file-writing instruction in the desk text', () => {
  assert.ok(!/Put long detail in a file/.test(v.DESK_VOICE));
  assert.ok(/offer to put the details on the desk/.test(v.DESK_VOICE));
});
