# Stage 1: Angular-App bauen
FROM node:22-alpine AS build
WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build -- --configuration production

# Stage 2: Mit Nginx ausliefern
FROM nginx:alpine
# Falls Angular (ab v17+) in dist/<projektname>/browser baut, Pfad ggf. anpassen!
COPY --from=build /app/dist/*/browser /usr/share/nginx/html

# Optional: Eigene nginx.conf für Angular-Routing (SPA Fallback auf index.html)
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
