FROM node:20-alpine

WORKDIR /app

# 依存関係だけ先にコピー（キャッシュ効かせる）
COPY app/package*.json ./
RUN npm install

# ソースコード
COPY app .

# Vite dev server
EXPOSE 5173
CMD ["npm", "run", "dev", "--", "--host"]
