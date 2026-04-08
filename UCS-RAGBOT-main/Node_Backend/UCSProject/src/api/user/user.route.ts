import express from 'express';
import { handleUserQuery } from './user.controller';
import { UserAuthenticate } from '../../middlewares/auth.middleware';
import { getdocuments, getuserDetails, updateDocumentTitleService } from './user.services';

const UserRouter = express.Router();
//@ts-ignore
UserRouter.post('/query', [UserAuthenticate], handleUserQuery);
//@ts-ignore
UserRouter.get('/documents', [UserAuthenticate], getdocuments);
//@ts-ignore
//UserRouter.put('/documents/update-title', [UserAuthenticate], updateDocumentTitleService);
//@ts-ignore
UserRouter.get('/profile',[UserAuthenticate], getuserDetails);

export default UserRouter;