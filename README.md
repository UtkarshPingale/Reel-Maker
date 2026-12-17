# ReelBot setup
1. Install ffmpeg, then: `pip install flask requests yt-dlp pillow`
2. Set env vars and run `python worker.py`:
   - `N8N_CALLBACK=https://YOUR-N8N/webhook/reelbot-done`
   - `WORKER_KEY=long-random-text`
   - `CHANNEL_NAME=@yourchannel`
   - `ANTHROPIC_API_KEY=...` (for AI hooks; without it every clip says "Wait for it")
   - Optional: `VIDEO_TITLE`, `ORDER=5,4,3,2,1`, `CLIP_SEC=8`
3. Import `reelbot_workflow.json` into n8n. Pick your Telegram credential, replace `YOUR_CHAT_ID`, and replace `change-me` (To Worker, Download Video, Key OK) with your WORKER_KEY.
4. Activate the workflow. The Telegram Trigger needs an HTTPS n8n URL.

If n8n runs in Docker: set `HOST=0.0.0.0` on the worker, use `http://host.docker.internal:5055` in the two HTTP nodes, and keep port 5055 closed to the internet.

Commands: `/reset`, `/retry`, `/session VALUE`.

The sessionid gives access to your Instagram account and passes through Telegram, so use a spare account. Only repost clips you have permission to use.
