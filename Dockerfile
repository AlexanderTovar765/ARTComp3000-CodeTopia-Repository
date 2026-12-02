# Classtopia: one container serves the game and the API. Build from this folder: docker build -t classtopia .
FROM node:22-slim
WORKDIR /app
COPY server/package*.json server/
RUN cd server && npm ci --omit=dev
COPY server server
COPY client client
ENV NODE_ENV=production PORT=3000 DB_PATH=/data/classtopia.db COOKIE_SECURE=1 TRUST_PROXY=1
VOLUME /data
EXPOSE 3000
USER node
HEALTHCHECK --interval=30s --timeout=3s CMD node -e "fetch('http://localhost:3000/api/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"
CMD ["node", "server/src/index.js"]
