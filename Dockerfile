# Build the React application
FROM node:22 AS build

WORKDIR /app

# Install dependencies from package-lock.json
COPY package*.json ./
RUN npm ci

# Copy application source
COPY . .

# Build the production application
RUN npm run build

# Serve the application using Nginx
FROM nginx:alpine

COPY --from=build /app/build /usr/share/nginx/html

COPY nginx/nginx.conf /etc/nginx/nginx.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]