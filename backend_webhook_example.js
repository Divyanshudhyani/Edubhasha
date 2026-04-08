// Example backend webhook for Twilio WhatsApp integration
// This should be added to your existing Node.js backend

const express = require('express');
const twilio = require('twilio');
const app = express();

// Twilio configuration
const accountSid = process.env.TWILIO_SID;
const authToken = process.env.TWILIO_AUTH_TOKEN;
const client = twilio(accountSid, authToken);

// Middleware
app.use(express.urlencoded({ extended: true }));
app.use(express.json());

// Webhook endpoint to receive WhatsApp messages
app.post('/webhook/whatsapp', async (req, res) => {
  try {
    const { From, To, Body } = req.body;
    
    console.log('Received WhatsApp message:', { From, To, Body });
    
    // Process the user query
    const userQuery = Body;
    const userNumber = From;
    
    // Generate response using your existing chat system
    const response = await processUserQuery(userQuery);
    
    // Send automated response
    await sendWhatsAppResponse(userNumber, response);
    
    res.status(200).send('Message processed');
  } catch (error) {
    console.error('Error processing WhatsApp message:', error);
    res.status(500).send('Error processing message');
  }
});

// Function to process user query (integrate with your existing chat system)
async function processUserQuery(query) {
  try {
    // This is where you integrate with your existing chat system
    // You can call your existing API endpoint
    const response = await fetch('http://localhost:3000/api/user/query', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        query: query,
        documents: [], // You might want to include selected documents
      }),
    });
    
    const data = await response.json();
    return data.response || 'Thank you for your query. This is an automated response from EDUBHASHA chatbot.';
  } catch (error) {
    console.error('Error processing query:', error);
    return 'Sorry, I encountered an error processing your query. Please try again.';
  }
}

// Function to send WhatsApp response
async function sendWhatsAppResponse(toNumber, message) {
  try {
    const message = await client.messages.create({
      from: 'whatsapp:+14155238886', // Your Twilio WhatsApp number
      to: toNumber,
      body: message,
    });
    
    console.log('WhatsApp response sent:', message.sid);
  } catch (error) {
    console.error('Error sending WhatsApp response:', error);
  }
}

// Start server
const PORT = process.env.PORT || 3001;
app.listen(PORT, () => {
  console.log(`WhatsApp webhook server running on port ${PORT}`);
});

module.exports = app;
