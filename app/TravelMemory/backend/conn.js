const mongoose = require('mongoose');

const URL = process.env.MONGO_URI;

mongoose.connect(URL, {
    serverSelectionTimeoutMS: 10000
});

mongoose.Promise = global.Promise;

const db = mongoose.connection;

db.on('connected', () => {
    console.log('MongoDB connected successfully');
});

db.on('error', (err) => {
    console.error('DB ERROR: ', err);
});

db.on('disconnected', () => {
    console.log('MongoDB disconnected');
});

module.exports = { db, mongoose };