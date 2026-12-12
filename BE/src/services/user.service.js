import { Op } from 'sequelize';
import AppError from '../utils/appError.js';
import { getPaginationParams, buildPaginationMeta } from '../utils/pagination.js';
import { User, RescuerProfile, UserVehicle, VehicleType } from '../models/index.js';

export const updateProfile = async (userId, data) => {
  const user = await User.findByPk(userId);
  if (!user) {
    throw new AppError('Không tìm thấy người dùng.', 404, 'USER_NOT_FOUND');
  }

  if (data.email && data.email !== user.email) {
    const emailExists = await User.findOne({
      where: { email: data.email, id: { [Op.ne]: userId } },
    });
    if (emailExists) {
      throw new AppError('Email đã được sử dụng bởi tài khoản khác.', 409, 'EMAIL_EXISTS');
    }
  }

  await user.update({
    full_name: data.full_name ?? user.full_name,
    email: data.email !== undefined ? data.email || null : user.email,
    avatar_url: data.avatar_url !== undefined ? data.avatar_url || null : user.avatar_url,
    fcm_token: data.fcm_token !== undefined ? data.fcm_token || null : user.fcm_token,
  });

  return User.findByPk(userId, {
    attributes: { exclude: ['password_hash'] },
    include: [{ model: RescuerProfile, as: 'rescuerProfile' }],
  });
};

export const listUsers = async (query) => {
  const { page, limit, offset } = getPaginationParams(query);
  const where = {};

  if (query.role) {
    where.role = query.role;
  }
  if (query.is_active !== undefined && query.is_active !== '') {
    where.is_active = query.is_active === 'true' || query.is_active === true;
  }
  if (query.search) {
    where[Op.or] = [
      { full_name: { [Op.like]: `%${query.search}%` } },
      { phone: { [Op.like]: `%${query.search}%` } },
      { email: { [Op.like]: `%${query.search}%` } },
    ];
  }

  const { rows, count } = await User.findAndCountAll({
    where,
    attributes: { exclude: ['password_hash'] },
    include: [{ model: RescuerProfile, as: 'rescuerProfile' }],
    order: [['created_at', 'DESC']],
    limit,
    offset,
  });

  return {
    items: rows,
    meta: buildPaginationMeta({ page, limit, total: count }),
  };
};

export const getUserById = async (id) => {
  const user = await User.findByPk(id, {
    attributes: { exclude: ['password_hash'] },
    include: [
      { model: RescuerProfile, as: 'rescuerProfile' },
      {
        model: UserVehicle,
        as: 'vehicles',
        include: [{ model: VehicleType, as: 'vehicleType' }],
      },
    ],
  });

  if (!user) {
    throw new AppError('Không tìm thấy người dùng.', 404, 'USER_NOT_FOUND');
  }

  return user;
};

export const toggleUserStatus = async (targetUserId, is_active, adminId) => {
  if (Number(targetUserId) === Number(adminId)) {
    throw new AppError('Không thể tự khóa tài khoản quản trị của chính mình.', 400, 'CANNOT_LOCK_SELF');
  }

  const user = await User.findByPk(targetUserId);
  if (!user) {
    throw new AppError('Không tìm thấy người dùng.', 404, 'USER_NOT_FOUND');
  }

  await user.update({ is_active });
  if (!is_active) {
    await RescuerProfile.update({ is_online: false }, { where: { user_id: user.id } });
  }

  const plain = user.toJSON();
  delete plain.password_hash;
  return plain;
};
