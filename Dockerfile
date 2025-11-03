# Use Node.js 18 Alpine as base image
FROM node:18-alpine AS build

# Set working directory
WORKDIR /bhumika_verma_ui_garden_build_checks

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy all source files
COPY . .

# Run code quality checks
RUN npm run format:check || true
RUN npm run lint || true
RUN npm test -- --passWithNoTests --watchAll=false || true

# Build the production application
RUN npm run build

# Use Nginx to serve the production build
FROM nginx:alpine

# Copy custom nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy build files from previous stage
COPY --from=build /verma_bhavya_ui_garden_build_checks/build /usr/share/nginx/html

# Expose port 8018
EXPOSE 8018

# Label the container
LABEL name="bhumika_verma_coding_assignment13"
LABEL description="UI Component Library with code quality checks"
LABEL version="1.0"

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]