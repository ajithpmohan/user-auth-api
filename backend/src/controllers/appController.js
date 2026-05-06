import { StatusCodes } from 'http-status-codes';

import ENV from '../utils/constants.js';

export const healthStatus = async (req, res) => {
  res.status(StatusCodes.OK).json({
    status: 'ok',
    domain: req.protocol + '://' + req.headers.host || '',
    environment: ENV.NODE_ENV || 'development',
    uptime: process.uptime(),
    timestamp: new Date().toISOString()
  });
};
