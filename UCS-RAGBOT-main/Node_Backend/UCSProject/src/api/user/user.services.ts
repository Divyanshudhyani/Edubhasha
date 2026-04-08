import { Request, Response } from 'express';
import  {fetchDocumentsFromDB, getUserDetailbyID, insertDocument, updateDocumentTitle} from '../../Models/userModel';
import multer from 'multer';
import axios from 'axios';
import FormData from 'form-data';
import fs from 'fs';
import { v4 as uuidv4 } from 'uuid'; 

export async function getdocuments(req: Request, res: Response) {
    try {
        // Fetch documents from the database
        const documents = await fetchDocumentsFromDB(); 
        return res.status(200).json({ documents })
    } catch (err) {
        console.error('[Get Documents Error]', err);
        return res.status(500).json({ error: 'Failed to fetch documents' });
    }
}

export async function getuserDetails(req: Request, res: Response) {
    try{
        const user = req.user; // Assuming user details are stored in req.user
        if (!user) {
            return res.status(401).json({ error: 'Unauthorized access' });
        }
        //@ts-ignore
        const userDetails = await getUserDetailbyID(user.id);
        return res.status(200).json({ userDetails });
    } catch (err) {
        console.error('[Get User Details Error]', err);
        return res.status(500).json({ error: 'Failed to fetch user details' });
    }
}

export async function updateDocumentTitleService(req: Request, res: Response) {
    try {
        const { docId, newTitle } = req.body;
        
        if (!docId || !newTitle) {
            return res.status(400).json({ error: 'Document ID and new title are required' });
        }
        
        const result = await updateDocumentTitle(docId, newTitle);
        
        if (!result) {
            return res.status(404).json({ error: 'Document not found' });
        }
        
        return res.status(200).json({ 
            message: 'Document title updated successfully',
            document: result 
        });
    } catch (err) {
        console.error('[Update Document Title Error]', err);
        return res.status(500).json({ error: 'Failed to update document title' });
    }
}

export async function handleUserDocumentUpload(req: Request, res: Response): Promise<void> {
    try {
        const file = req.file;
        const user = req.user;
        const title = req.body.title || file?.originalname || 'Untitled Document';

        if (!file) {
            res.status(400).json({ error: 'No file uploaded' });
            return;
        }

        const docId = uuidv4();
        
        // Send file to Python backend for processing
        const form = new FormData();
        form.append('file', fs.createReadStream(file.path));
        form.append('doc_id', docId);
        form.append('title', title);

        const pythonRes = await axios.post(
            'http://localhost:8000/ingest',
            form,
            { headers: form.getHeaders() }
        );

        if (pythonRes.status !== 200) {
            res.status(500).json({ error: 'Failed to process document'});
            return;
        }

        // Save metadata to PostgreSQL
        //@ts-ignore
        const result = await insertDocument(docId, title, user.id);
        if (!result) {
            res.status(500).json({ error: 'Failed to save document metadata' });
            return;
        }

        res.json({
            message: 'Document uploaded successfully',
            documentId: docId,
            title: title,
            pythonResponse: pythonRes.data
        });
    } catch (err) {
        console.error('[User Upload Error]', err);
        res.status(500).json({ error: 'Upload failed' });
    }
}