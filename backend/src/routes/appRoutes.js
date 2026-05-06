import express from 'express';

import * as AppController from '../controllers/appController.js';

const router = express.Router();

router.get('/', AppController.healthStatus);

export default router;
