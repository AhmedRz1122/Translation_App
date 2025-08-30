# Translation App Backend

A Node.js backend server built with Express.js for the Translation App.

## Prerequisites

- Node.js (version 14 or higher)
- npm (comes with Node.js)

## Installation

1. Clone the repository
2. Navigate to the project directory
3. Install dependencies:
   ```bash
   npm install
   ```

## Running the Server

### Development Mode
```bash
npm run dev
```

### Production Mode
```bash
npm start
```

The server will start on port 3000 by default. You can change this by setting the `PORT` environment variable.

## API Endpoints

- `GET /` - Welcome message
- `GET /health` - Health check endpoint

## Project Structure

- `index.js` - Main server file
- `package.json` - Project dependencies and scripts
- `node_modules/` - Installed packages (auto-generated)

## Dependencies

- **express**: Web framework for Node.js
- **Additional packages**: Install as needed for your translation app features

## Next Steps

1. Add translation-related routes and logic
2. Integrate with translation APIs
3. Add database connectivity
4. Implement authentication
5. Add error handling and validation
