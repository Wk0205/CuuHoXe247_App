import AppError from '../utils/appError.js';
import { VehicleType, IncidentCategory, ServicePricing } from '../models/index.js';

// === Vehicle Types ===
export const listVehicleTypes = async (onlyActive = false) => {
  const where = onlyActive ? { is_active: true } : {};
  return VehicleType.findAll({ where, order: [['id', 'ASC']] });
};

export const createVehicleType = async (data) => {
  return VehicleType.create(data);
};

export const updateVehicleType = async (id, data) => {
  const item = await VehicleType.findByPk(id);
  if (!item) {
    throw new AppError('Không tìm thấy loại phương tiện.', 404, 'VEHICLE_TYPE_NOT_FOUND');
  }
  await item.update(data);
  return item;
};

export const deleteVehicleType = async (id) => {
  const item = await VehicleType.findByPk(id);
  if (!item) {
    throw new AppError('Không tìm thấy loại phương tiện.', 404, 'VEHICLE_TYPE_NOT_FOUND');
  }
  await item.destroy();
  return true;
};

// === Incident Categories ===
export const listIncidentCategories = async (onlyActive = false) => {
  const where = onlyActive ? { is_active: true } : {};
  return IncidentCategory.findAll({ where, order: [['id', 'ASC']] });
};

export const createIncidentCategory = async (data) => {
  return IncidentCategory.create(data);
};

export const updateIncidentCategory = async (id, data) => {
  const item = await IncidentCategory.findByPk(id);
  if (!item) {
    throw new AppError('Không tìm thấy danh mục sự cố.', 404, 'INCIDENT_CATEGORY_NOT_FOUND');
  }
  await item.update(data);
  return item;
};

export const deleteIncidentCategory = async (id) => {
  const item = await IncidentCategory.findByPk(id);
  if (!item) {
    throw new AppError('Không tìm thấy danh mục sự cố.', 404, 'INCIDENT_CATEGORY_NOT_FOUND');
  }
  await item.destroy();
  return true;
};

// === Service Pricings ===
export const listServicePricings = async (query = {}) => {
  const where = {};
  if (query.vehicle_type_id) where.vehicle_type_id = query.vehicle_type_id;
  if (query.incident_category_id) where.incident_category_id = query.incident_category_id;
  if (query.only_active === 'true') where.is_active = true;

  return ServicePricing.findAll({
    where,
    include: [
      { model: VehicleType, as: 'vehicleType' },
      { model: IncidentCategory, as: 'incidentCategory' },
    ],
    order: [
      ['vehicle_type_id', 'ASC'],
      ['incident_category_id', 'ASC'],
    ],
  });
};

export const upsertServicePricing = async (data) => {
  const [vehicleType, incidentCategory] = await Promise.all([
    VehicleType.findByPk(data.vehicle_type_id),
    IncidentCategory.findByPk(data.incident_category_id),
  ]);

  if (!vehicleType) {
    throw new AppError('Loại phương tiện không tồn tại.', 404, 'VEHICLE_TYPE_NOT_FOUND');
  }
  if (!incidentCategory) {
    throw new AppError('Danh mục sự cố không tồn tại.', 404, 'INCIDENT_CATEGORY_NOT_FOUND');
  }

  const existing = await ServicePricing.findOne({
    where: {
      vehicle_type_id: data.vehicle_type_id,
      incident_category_id: data.incident_category_id,
    },
  });

  if (existing) {
    await existing.update(data);
    return ServicePricing.findByPk(existing.id, {
      include: [
        { model: VehicleType, as: 'vehicleType' },
        { model: IncidentCategory, as: 'incidentCategory' },
      ],
    });
  }

  const created = await ServicePricing.create(data);
  return ServicePricing.findByPk(created.id, {
    include: [
      { model: VehicleType, as: 'vehicleType' },
      { model: IncidentCategory, as: 'incidentCategory' },
    ],
  });
};

export const estimatePrice = async ({ vehicle_type_id, incident_category_id, distance_km = 3, is_night = false }) => {
  const pricing = await ServicePricing.findOne({
    where: {
      vehicle_type_id,
      incident_category_id,
      is_active: true,
    },
    include: [
      { model: VehicleType, as: 'vehicleType' },
      { model: IncidentCategory, as: 'incidentCategory' },
    ],
  });

  if (!pricing) {
    throw new AppError('Chưa cấu hình bảng giá cho loại xe và sự cố này.', 404, 'PRICING_NOT_FOUND');
  }

  const basePrice = Number(pricing.base_price);
  const distancePrice = Number((Number(pricing.price_per_km) * Number(distance_km)).toFixed(2));
  const nightSurcharge = is_night ? Number(pricing.night_surcharge) : 0;
  const estimatedTotal = basePrice + distancePrice + nightSurcharge;

  return {
    vehicle_type: pricing.vehicleType,
    incident_category: pricing.incidentCategory,
    distance_km: Number(distance_km),
    base_price: basePrice,
    price_per_km: Number(pricing.price_per_km),
    distance_price: distancePrice,
    night_surcharge: nightSurcharge,
    estimated_total: estimatedTotal,
    estimated_duration_min: pricing.estimated_duration_min,
  };
};
