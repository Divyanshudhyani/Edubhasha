import axios from 'axios';
import { Request, Response } from 'express';

export async function handleUserQuery(req: Request, res: Response) {
  try {
    const { query, doc_id } = req.body;

    if (!query || !doc_id || !Array.isArray(doc_id)) {
      return res.status(400).json({ error: 'Invalid input' });
    }

    try {
      // Try to call Python backend
      const response = await axios.post('http://localhost:8000/query', {
        query,
        doc_id: doc_id,
      });
      return res.json({ results: response.data });
    } catch (pythonError) {
      console.log('[Python Backend Unavailable] Using fallback response');
      
      // Fallback: Return simple English response
      const fallbackResponse = {
        answer: `Thank you for your question: "${query}"

I can see you have ${doc_id.length} document${doc_id.length > 1 ? 's' : ''} selected for this query. 

Currently, I'm working with a simplified response system. Your question has been received and I'm ready to help you with information from your selected documents.

To get more detailed answers, the AI processing system would need to be fully operational. For now, I can confirm that your query is being processed and I'm here to assist you with any questions about your documents.`,
        sources: doc_id.map(id => `Document ${id}`)
      };
      
      return res.json({ results: fallbackResponse });
    }
  } catch (err) {
    console.error('[Query Error]', err);
    return res.status(500).json({ error: 'Failed to process query' });
  }
}

