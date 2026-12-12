import AppError from '../utils/appError.js';
import { sequelize, UserVehicle, VehicleType } from '../models/index.js';

export const getMyVehicles = async (userId) => {
  return UserVehicle.findAll({
    where: { user_id: userId },
    include: [{ model: VehicleType, as: 'vehicleType' }],
    order: [
      ['is_default', 'DESC'],
      ['created_at', 'DESC'],
    ],
  });
};

export const createVehicle = async (userId, data) => {
  const vehicleType = await VehicleType.findByPk(data.vehicle_type_id);
  if (!vehicleType || !vehicleType.is_active) {
    throw new AppError('Loại phương tiện không tồn tại hoặc đang ngừng hỗ trợ.', 404, 'VEHICLE_TYPE_NOT_FOUND');
  }

  return sequelize.transaction(async (transaction) => {
    const existingCount = await UserVehicle.count({
      where: { user_id: userId },
      transaction,
    });

    const shouldBeDefault = data.is_default || existingCount === 0;
    if (shouldBeDefault) {
      await UserVehicle.update(
        { is_default: false },
        { where: { user_id: userId }, transaction }
      );
    }

    const created = await UserVehicle.create(
      {
        ...data,
        user_id: userId,
        license_plate: data.license_plate.toUpperCase(),
        is_default: shouldBeDefault,
      },
      { transaction }
    );

    return UserVehicle.findByPk(created.id, {
      include: [{ model: VehicleType, as: 'vehicleType' }],
      transaction,
    });
  });
};

export const updateVehicle = async (userId, vehicleId, data) => {
  const vehicle = await UserVehicle.findOne({
    where: { id: vehicleId, user_id: userId },
  });

  if (!vehicle) {
    throw new AppError('Không tìm thấy phương tiện của bạn.', 404, 'VEHICLE_NOT_FOUND');
  }

  if (data.vehicle_type_id) {
    const vehicleType = await VehicleType.findByPk(data.vehicle_type_id);
    if (!vehicleType) {
      throw new AppError('Loại phương tiện không tồn tại.', 404, 'VEHICLE_TYPE_NOT_FOUND');
    }
  }

  return sequelize.transaction(async (transaction) => {
    if (data.is_default === true) {
      await UserVehicle.update(
        { is_default: false },
        { where: { user_id: userId }, transaction }
      );
    }

    await vehicle.update(
      {
        ...data,
        license_plate: data.license_plate ? data.license_plate.toUpperCase() : vehicle.license_plate,
      },
      { transaction }
    );

    return UserVehicle.findByPk(vehicle.id, {
      include: [{ model: VehicleType, as: 'vehicleType' }],
      transaction,
    });
  });
};

export const deleteVehicle = async (userId, vehicleId) => {
  const vehicle = await UserVehicle.findOne({
    where: { id: vehicleId, user_id: userId },
  });

  if (!vehicle) {
    throw new AppError('Không tìm thấy phương tiện để xóa.', 404, 'VEHICLE_NOT_FOUND');
  }

  await vehicle.destroy();
  return true;
};
