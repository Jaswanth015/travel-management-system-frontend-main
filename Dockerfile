# Step 1: Build the React (Vite) app
FROM node:18-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Step 2: Serve built app with Vite preview (no nginx)
FROM node:18-alpine AS serve
WORKDIR /app
COPY --from=build /app /app
EXPOSE 5173
CMD ["npm", "run", "preview", "--", "--host"]
