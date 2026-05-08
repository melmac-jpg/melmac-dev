# Stage 1: Build
FROM node:18-alpine AS build

WORKDIR /app

# Ensure legacy peer dependencies or forced resolution if using older Angular versions.
# Melmac angular package.json seems older but with some angular 18 updates.
RUN apk add --no-cache build-base g++ cairo-dev pango-dev jpeg-dev giflib-dev librsvg-dev
COPY package*.json ./
RUN npm install --legacy-peer-deps

COPY . .
RUN npm run build:prod

# Stage 2: Serve
FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
