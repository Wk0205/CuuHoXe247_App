import dotenv from 'dotenv';

dotenv.config();

const appConfig = {
  env: process.env.NODE_ENV || 'development',
  port: parseInt(process.env.PORT || '5000', 10),
  apiPrefix: process.env.API_PREFIX || '/api/v1',
  jwt: {
    secret: process.env.JWT_SECRET || 'cuu_ho_xe_default_secret',
    expiresIn: process.env.JWT_EXPIRES_IN || '7d',
    refreshSecret: process.env.JWT_REFRESH_SECRET || 'cuu_ho_xe_refresh_secret',
    refreshExpiresIn: process.env.JWT_REFRESH_EXPIRES_IN || '30d',
  },
  business: {
    defaultCommissionRate: parseFloat(process.env.DEFAULT_COMMISSION_RATE || '15'),
    defaultSearchRadiusKm: parseFloat(process.env.DEFAULT_SEARCH_RADIUS_KM || '15'),
  },
  vnpay: {
    tmnCode: process.env.VNP_TMN_CODE || 'DEMO_TMN',
    hashSecret: process.env.VNP_HASH_SECRET || 'DEMO_SECRET_KEY_VNPAY_SANDBOX',
    url: process.env.VNP_URL || 'https://sandbox.vnpayment.vn/paymentv2/vpcpay.html',
    returnUrl: process.env.VNP_RETURN_URL || 'http://localhost:5000/api/v1/payments/vnpay-return',
  },
  vietqr: {
    bankId: process.env.VIETQR_BANK_ID || 'MB',
    bankName: process.env.VIETQR_BANK_NAME || 'MB Bank (Ngân hàng Quân Đội)',
    accountNo: process.env.VIETQR_ACCOUNT_NO || '333377789',
    accountName: process.env.VIETQR_ACCOUNT_NAME || 'TRUNG TAM CUU HO 247',
  },
  ai: {
    groqApiKey: process.env.GROQ_API_KEY || '',
    groqModel: process.env.GROQ_MODEL || 'openai/gpt-oss-120b',
    geminiApiKey: process.env.GEMINI_API_KEY || '',
    geminiModel: process.env.GEMINI_MODEL || 'gemini-2.0-flash',
  },
  roles: {
    CUSTOMER: 'CUSTOMER',
    RESCUER: 'RESCUER',
    ADMIN: 'ADMIN',
  },
  rescueStatus: {
    PENDING: 'PENDING',
    ACCEPTED: 'ACCEPTED',
    ON_THE_WAY: 'ON_THE_WAY',
    IN_PROGRESS: 'IN_PROGRESS',
    COMPLETED: 'COMPLETED',
    CANCELLED: 'CANCELLED',
  },
  approvalStatus: {
    PENDING: 'PENDING',
    APPROVED: 'APPROVED',
    REJECTED: 'REJECTED',
  },
  quoteStatus: {
    PENDING: 'PENDING',
    APPROVED: 'APPROVED',
    REJECTED: 'REJECTED',
  },
  paymentMethod: {
    CASH: 'CASH',
    BANK_TRANSFER: 'BANK_TRANSFER',
    VNPAY: 'VNPAY',
  },
  paymentStatus: {
    PENDING: 'PENDING',
    PAID: 'PAID',
    FAILED: 'FAILED',
    REFUNDED: 'REFUNDED',
  },
  complaintStatus: {
    OPEN: 'OPEN',
    IN_REVIEW: 'IN_REVIEW',
    RESOLVED: 'RESOLVED',
    REJECTED: 'REJECTED',
  },
};

export default appConfig;
