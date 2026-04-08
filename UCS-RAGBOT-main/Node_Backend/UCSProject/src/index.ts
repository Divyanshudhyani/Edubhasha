import express from 'express';
import config from './configs/config';
import { createTables } from './Models/CreateTable';
import {errorHandler} from './middlewares/error.middleware';
import authRoutes from './api/auth/auth.routes';
import Adminrouter  from './api/admin/admin.router';
import session from 'express-session';
import passport from 'passport'; 
import dotenv from 'dotenv';
import UserRouter from './api/user/user.route';
import './configs/passport-config';  
import cors from 'cors';
import twilio from 'twilio';

dotenv.config();  // Load environment variables from .env file
const app = express();

app.use(express.json());
app.use(errorHandler);


// Debug middleware to log all requests
app.use((req, res, next) => {
  console.log(`${req.method} ${req.path} - Origin: ${req.headers.origin}`);
  next();
});

// CORS configuration - consolidated into one middleware
app.use(cors({
  origin: true, // Allow all origins for development
  credentials: true,               // allow cookies if needed
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization', 'X-Requested-With', 'Accept']
}));

// Add CORS preflight handling for all routes
app.options(/.*/, cors());


//app.use('/api/user', userRoutes);
console.log(config.Session_secret)
app.use(session({
  secret: config.Session_secret,  // Set a secret key for session encryption
  resave: false,
  saveUninitialized: true
}));

app.use(passport.initialize());  // Initialize Passport.js
app.use(passport.session()); 
 
app.use('/auth', authRoutes);
app.use('/api/admin', Adminrouter);
app.use('/api/user', UserRouter);

// Twilio WhatsApp webhook
app.post('/webhook/whatsapp', async (req, res) => {
  try {
    const { From, To, Body } = req.body;
    
    console.log('Received WhatsApp message:', { From, To, Body });
    
    // Process the user query with your existing chat system
    const response = await processUserQuery(Body);
    
    // Send automated response back via Twilio
    await sendWhatsAppResponse(From, response);
    
    res.status(200).send('Message processed');
  } catch (error) {
    console.error('Error processing WhatsApp message:', error);
    res.status(500).send('Error processing message');
  }
});

// Function to process user query using existing chat system
async function processUserQuery(query: string) {
  try {
    // Call your existing chat API endpoint
    const response = await fetch(`http://localhost:${config.port}/api/user/query`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        query: query,
        documents: [], // You can include selected documents if needed
      }),
    });
    
    const data = await response.json();
    return data.response || 'Thank you for your query. This is an automated response from EDUBHASHA chatbot.';
  } catch (error) {
    console.error('Error processing query:', error);
    return 'Sorry, I encountered an error processing your query. Please try again.';
  }
}

// Function to send WhatsApp response via Twilio
async function sendWhatsAppResponse(toNumber: string, message: string) {
  try {
    const client = twilio(process.env.TWILIO_SID, process.env.TWILIO_AUTH_TOKEN);
    
    const messageResponse = await client.messages.create({
      from: 'whatsapp:+14155238886', // Your Twilio WhatsApp number
      to: toNumber,
      body: message,
    });
    
    console.log('WhatsApp response sent:', messageResponse.sid);
  } catch (error) {
    console.error('Error sending WhatsApp response:', error);
  }
}

createTables();

app.listen(config.port, '0.0.0.0', () => {
    console.log('Server started at:', config.port);
  });

export default app;
 