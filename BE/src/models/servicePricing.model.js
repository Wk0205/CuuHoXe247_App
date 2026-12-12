import { DataTypes } from 'sequelize';
import sequelize from '../config/database.js';

const ServicePricing = sequelize.define(
  'ServicePricing',
  {
    id: {
      type: DataTypes.BIGINT.UNSIGNED,
      autoIncrement: true,
      primaryKey: true,
    },
    vehicle_type_id: {
      type: DataTypes.BIGINT.UNSIGNED,
      allowNull: false,
    },
    incident_category_id: {
      type: DataTypes.BIGINT.UNSIGNED,
      allowNull: false,
    },
    base_price: {
      type: DataTypes.DECIMAL(12, 2),
      allowNull: false,
      defaultValue: 0,
    },
    price_per_km: {
      type: DataTypes.DECIMAL(12, 2),
      allowNull: false,
      defaultValue: 0,
    },
    night_surcharge: {
      type: DataTypes.DECIMAL(12, 2),
      allowNull: false,
      defaultValue: 0,
    },
    estimated_duration_min: {
      type: DataTypes.INTEGER.UNSIGNED,
      allowNull: false,
      defaultValue: 30,
    },
    is_active: {
      type: DataTypes.BOOLEAN,
      allowNull: false,
      defaultValue: true,
    },
  },
  {
    tableName: 'service_pricings',
    timestamps: true,
    createdAt: 'created_at',
    updatedAt: 'updated_at',
  }
);

export default ServicePricing;
