FROM node:20-slim

WORKDIR /owlet
RUN mkdir -p /owlet/workspace

COPY openclaw.json /owlet/openclaw.json
COPY SOUL.md /owlet/workspace/SOUL.md
COPY IDENTITY.md /owlet/workspace/IDENTITY.md
COPY USER.md /owlet/workspace/USER.md
COPY AGENTS.md /owlet/workspace/AGENTS.md
COPY TOOLS.md /owlet/workspace/TOOLS.md

EXPOSE 18789

CMD ["npx", "-y", "openclaw", "gateway", "start"]
