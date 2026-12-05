import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import morgan from 'morgan';
import appConfig from './config/app.config.js';
import apiRoutes from './routes/index.js';
import { notFoundHandler, errorHandler } from './middlewares/error.middleware.js';

const app = express();

app.use(helmet({ crossOriginResourcePolicy: { policy: 'cross-origin' } }));
app.use(cors());
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true, limit: '10mb' }));

if (appConfig.env !== 'test') {
  app.use(morgan(appConfig.env === 'development' ? 'dev' : 'combined'));
}

app.get('/', (req, res) => {
  res.status(200).json({
    success: true,
    message: 'Hệ thống RESTful API Cứu hộ Xe máy & Ô tô (Tuần 2 - Auth Starter)',
    data: {
      version: '1.0.0',
      apiPrefix: appConfig.apiPrefix,
    },
  });
});

app.use(appConfig.apiPrefix, apiRoutes);

app.use(notFoundHandler);
app.use(errorHandler);

export default app;
