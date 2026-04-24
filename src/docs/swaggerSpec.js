import path, { dirname } from 'path';
import swaggerJSDoc from 'swagger-jsdoc';
import swaggerUi from 'swagger-ui-express';
import { fileURLToPath } from 'url';

import ENV from '../utils/constants.js';

const __dirname = dirname(fileURLToPath(import.meta.url));

const swaggerSpec = swaggerJSDoc({
  definition: {
    openapi: '3.0.0',
    info: {
      title: 'User Authentication APIs',
      version: '1.0.0',
      description:
        'A secure and scalable authentication API built with Node.js and Express.js, designed for user management and session handling.',
      contact: {
        name: 'Ajith P Mohan'
      }
    }
  },
  apis: [path.join(__dirname, '*.yaml')]
});

function setupSwagger(app) {
  // Serve Swagger static assets
  app.use('/api-docs', swaggerUi.serve);

  // Dynamic Swagger UI
  app.get('/api-docs', (req, res, next) => {
    const protocol = req.headers['x-forwarded-proto'] || req.protocol;
    const host = req.headers['x-forwarded-host'] || req.headers.host;

    const dynamicSpec = {
      ...swaggerSpec,
      servers: [{ url: `${protocol}://${host}/api/v1` }]
    };

    return swaggerUi.setup(dynamicSpec, {
      explorer: true,
      customCssUrl: ENV.SWAGGER_CSS_URL,
      swaggerOptions: {
        withCredentials: true
      }
    })(req, res, next);
  });
}

export default setupSwagger;
