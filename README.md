# bhumika_verma_UI_Garden_Build_Checks

## Overview
UI Component Library with automated code quality checks using Husky pre-commit hooks and GitHub Actions CI/CD pipeline. Runs on Docker at localhost:8018.

## Quick Start

### Build Docker Image
```
docker build -t bhumika_verma_coding_assignment13 .
```

### Run Container
```
docker run -d -p 8018:8018 --name verma_bhavya_coding_assignment13 verma_bhavya_coding_assignment13
```

### Access Application
http://localhost:8018

### Stop Container
```
docker stop bhumika_verma_coding_assignment13
docker rm bhumika_verma_coding_assignment13
```



### Install Dependencies
```
npm install
npm run prepare
```

### Run Development Server
```
npm start
```

## Features
- Prettier code formatting checks
- ESLint code quality validation
- Pre-commit hooks with Husky
- Automated test execution
- GitHub Actions CI/CD pipeline

## Pre-commit Checks
Every commit automatically runs:
1. Prettier formatting check
2. ESLint validation
3. All tests

If any check fails, commit is blocked.

### Manual Commands
```
npm run format:check
npm run lint
npm test
```

## GitHub Actions
Runs automatically on push/pull request:
- Installs dependencies
- Runs Prettier checks
- Runs ESLint checks
- Runs all tests
- Builds production app

## Docker Details
- Container Name: verma_bhavya_coding_assignment13
- Working Directory: /bhumika_verma_ui_garden_build_checks
- Port: 8018

## Troubleshooting

### Pre-commit hooks not working
```
npm run prepare
chmod +x .husky/pre-commit
```

### Port already in use
```
docker stop $(docker ps -q --filter "publish=8018")
```

### Docker build fails
```
docker system prune -a
docker build --no-cache -t bhumika_verma_coding_assignment13 .
```

