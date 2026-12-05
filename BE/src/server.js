import app from './app.js';
import appConfig from './config/app.config.js';
import { connectDatabase } from './config/database.js';
import './models/index.js';

const startServer = async () => {
  try {
    await connectDatabase();

    app.listen(appConfig.port, () => {
      console.log(`🚀 Server đang chạy tại http://localhost:${appConfig.port}`);
      console.log(`📚 API Base URL: http://localhost:${appConfig.port}${appConfig.apiPrefix}`);
      console.log(`🌍 Môi trường: ${appConfig.env}`);
    });
  } catch (error) {
    console.error('❌ Không thể khởi động server:', error);
    process.exit(1);
  }
};

startServer();
