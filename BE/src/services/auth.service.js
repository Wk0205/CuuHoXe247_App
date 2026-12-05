import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import { Op } from 'sequelize';
import appConfig from '../config/app.config.js';
import AppError from '../utils/appError.js';
import { sequelize, User, RescuerProfile } from '../models/index.js';

const signTokens = (user) => {
  const payload = { id: user.id, role: user.role, phone: user.phone };
  const accessToken = jwt.sign(payload, appConfig.jwt.secret, {
    expiresIn: appConfig.jwt.expiresIn,
  });
  const refreshToken = jwt.sign(payload, appConfig.jwt.refreshSecret, {
    expiresIn: appConfig.jwt.refreshExpiresIn,
  });
  return { accessToken, refreshToken };
};

const sanitizeUser = (user) => {
  const plain = user.toJSON ? user.toJSON() : { ...user };
  delete plain.password_hash;
  return plain;
};

export const register = async (payload) => {
  const {
    full_name,
    phone,
    email,
    password,
    role = appConfig.roles.CUSTOMER,
    garage_name,
    address,
    identity_card_number,
    business_license_number,
    driver_license_number,
    supported_vehicle_types,
    current_lat,
    current_lng,
  } = payload;

  const existingUser = await User.findOne({
    where: {
      [Op.or]: [
        { phone },
        ...(email ? [{ email }] : []),
      ],
    },
  });

  if (existingUser) {
    throw new AppError('Số điện thoại hoặc email đã được đăng ký.', 409, 'USER_ALREADY_EXISTS');
  }

  const password_hash = await bcrypt.hash(password, 10);

  const createdUser = await sequelize.transaction(async (transaction) => {
    const user = await User.create(
      {
        full_name,
        phone,
        email: email || null,
        password_hash,
        role,
      },
      { transaction }
    );

    if (role === appConfig.roles.RESCUER) {
      await RescuerProfile.create(
        {
          user_id: user.id,
          garage_name,
          address,
          identity_card_number,
          business_license_number: business_license_number || null,
          driver_license_number: driver_license_number || null,
          supported_vehicle_types: supported_vehicle_types || 'MOTORCYCLE,CAR',
          current_lat: current_lat ?? null,
          current_lng: current_lng ?? null,
          approval_status: appConfig.approvalStatus.PENDING,
          commission_rate: appConfig.business.defaultCommissionRate,
        },
        { transaction }
      );
    }

    return user;
  });

  const fullUser = await User.findByPk(createdUser.id, {
    attributes: { exclude: ['password_hash'] },
    include: [{ model: RescuerProfile, as: 'rescuerProfile' }],
  });

  const tokens = signTokens(fullUser);
  return { user: fullUser, ...tokens };
};

export const login = async ({ identifier, password, fcm_token }) => {
  const user = await User.findOne({
    where: {
      [Op.or]: [{ phone: identifier }, { email: identifier }],
    },
    include: [{ model: RescuerProfile, as: 'rescuerProfile' }],
  });

  if (!user) {
    throw new AppError('Thông tin đăng nhập không chính xác.', 401, 'INVALID_CREDENTIALS');
  }

  if (!user.is_active) {
    throw new AppError('Tài khoản đã bị khóa. Vui lòng liên hệ quản trị viên.', 403, 'ACCOUNT_LOCKED');
  }

  const isMatch = await bcrypt.compare(password, user.password_hash);
  if (!isMatch) {
    throw new AppError('Thông tin đăng nhập không chính xác.', 401, 'INVALID_CREDENTIALS');
  }

  const updateFields = { last_login_at: new Date() };
  if (fcm_token) {
    updateFields.fcm_token = fcm_token;
  }
  await user.update(updateFields);

  const tokens = signTokens(user);
  return { user: sanitizeUser(user), ...tokens };
};

export const getProfile = async (userId) => {
  const user = await User.findByPk(userId, {
    attributes: { exclude: ['password_hash'] },
    include: [{ model: RescuerProfile, as: 'rescuerProfile' }],
  });

  if (!user) {
    throw new AppError('Không tìm thấy tài khoản.', 404, 'USER_NOT_FOUND');
  }

  return user;
};

export const changePassword = async (userId, { current_password, new_password }) => {
  const user = await User.findByPk(userId);
  if (!user) {
    throw new AppError('Không tìm thấy tài khoản.', 404, 'USER_NOT_FOUND');
  }

  const isMatch = await bcrypt.compare(current_password, user.password_hash);
  if (!isMatch) {
    throw new AppError('Mật khẩu hiện tại không chính xác.', 400, 'WRONG_CURRENT_PASSWORD');
  }

  const newHash = await bcrypt.hash(new_password, 10);
  await user.update({ password_hash: newHash });
  return true;
};
