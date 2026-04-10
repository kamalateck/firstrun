 
FROM node:24-alpine AS builder

 
WORKDIR /app
 
COPY package*.json ./

 
RUN npm install

 
COPY . .

# Optional: build step (if you use TypeScript or bundler)
# RUN npm run build



# Stage 2: Production stage
FROM node:24-alpine AS production

WORKDIR /app

# Copy package.json and install only production dependencies
COPY package*.json ./
RUN npm install --omit=dev

# Copy built or source files from builder
COPY --from=builder /app/src ./src

# Expose the port
EXPOSE 3000

# Start the app
CMD ["node", "src/index.js"]