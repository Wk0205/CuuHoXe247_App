import sequelize from '../config/database.js';
import User from './user.model.js';
import VehicleType from './vehicleType.model.js';
import UserVehicle from './userVehicle.model.js';
import RescuerProfile from './rescuerProfile.model.js';
import IncidentCategory from './incidentCategory.model.js';
import ServicePricing from './servicePricing.model.js';

// 1. User <-> UserVehicle & RescuerProfile
User.hasMany(UserVehicle, { foreignKey: 'user_id', as: 'vehicles' });
UserVehicle.belongsTo(User, { foreignKey: 'user_id', as: 'owner' });

VehicleType.hasMany(UserVehicle, { foreignKey: 'vehicle_type_id', as: 'userVehicles' });
UserVehicle.belongsTo(VehicleType, { foreignKey: 'vehicle_type_id', as: 'vehicleType' });

User.hasOne(RescuerProfile, { foreignKey: 'user_id', as: 'rescuerProfile' });
RescuerProfile.belongsTo(User, { foreignKey: 'user_id', as: 'user' });

User.hasMany(RescuerProfile, { foreignKey: 'approved_by', as: 'approvedRescuers' });
RescuerProfile.belongsTo(User, { foreignKey: 'approved_by', as: 'approver' });

// 2. Catalog & ServicePricing
VehicleType.hasMany(ServicePricing, { foreignKey: 'vehicle_type_id', as: 'pricings' });
ServicePricing.belongsTo(VehicleType, { foreignKey: 'vehicle_type_id', as: 'vehicleType' });

IncidentCategory.hasMany(ServicePricing, { foreignKey: 'incident_category_id', as: 'pricings' });
ServicePricing.belongsTo(IncidentCategory, { foreignKey: 'incident_category_id', as: 'incidentCategory' });

export {
  sequelize,
  User,
  VehicleType,
  UserVehicle,
  RescuerProfile,
  IncidentCategory,
  ServicePricing,
};
