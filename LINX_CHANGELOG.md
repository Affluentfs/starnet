# Linx change log (branch linx-main)

Base: upstream github.com/androoAGI/starnet at 9e6b45c9 (same build as the installed app, v0.16.0).
License: MIT for the code. The StarNet name, logo, station art and sprites are not licensed; anything we share must use our own name and art (NOTICE.md, TERMS.md).

## 2026-12-15 — Short spoken replies at the desk
- What: a turn the Commander speaks in COMMS now carries a short spoken-reply instruction (answer first, one to three sentences, no markdown, offer details on the desk). Telegram voice notes, typed turns and the terminal are unchanged.
- Why: desk voice turns had no spoken-reply guidance, so replies were long and slow to hear.
- Files: sidecar/remote/voice-style.js, sidecar/index.js (runOnceCore, after applyVoiceTurnRoute), test/linx-desk-voice.test.js.
- Checked by: TESSA (finding), Thor (review; asked for the COMMS-only gate and "offer, don't write" wording, both done), Devin (build and tests).
- Tests: node --check on both files; test/linx-desk-voice.test.js 6/6; upstream remote-voice, voice-chat-route, voice-chat-model.e2e, voice-flow, remote-voice-ownership, voice-reply.census all OK.
- Status: deployed to the installed app 2026-12-15 11:47 PM ET with scripts/linx_deploy.ps1 (Devin workspace); file hashes and syntax checked. Originals backed up to agent-brain\starnet-backups\20261215-234719. Takes effect at the next StarNet restart.

## Open items
- GitHub fork: done, github.com/Affluentfs/starnet (public, as GitHub requires for forks of public repos).
- A StarNet update will overwrite our deployed files; re-run the deploy script after any update until we ship our own build.
- Own name, logo and art before anything is shared.
- Turn off the upstream update feed in our build.
- Settings-only speed gains to try in the app: built-in local voice on, Turn-end Auto, a faster VOICE CHAT MODEL with reasoning off (claude-cli support unknown, needs confirmation).
