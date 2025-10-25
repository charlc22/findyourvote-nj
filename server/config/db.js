const { Pool } = require('pg');
require('dotenv').config();

// Support both connection string (for production/Railway/Render) and individual params (for local dev)
const pool = new Pool({
    connectionString: process.env.DATABASE_URL,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    host: process.env.DB_HOST || 'localhost',
    database: process.env.DB_NAME,
    port: process.env.DB_PORT || 5432,
    ssl: process.env.DB_SSL === 'true' ? { rejectUnauthorized: false } : false
});

// Test connection on startup
pool.on('connect', () => {
    console.log('Connected to PostgreSQL database');
});

pool.on('error', (err) => {
    console.error('Unexpected error on idle client', err);
    process.exit(-1);
});

async function getConnection() {
    try {
        // Return the pool directly - PostgreSQL client handles connection pooling
        return pool;
    } catch (error) {
        console.error('Database connection failed:', error);
        throw error;
    }
}

module.exports = {
    getConnection,
    pool
};