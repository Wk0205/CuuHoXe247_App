import { DataTypes } from 'sequelize';
import sequelize from '../config/database.js';
import appConfig from '../config/app.config.js';

const RescuerProfile = sequelize.define(
  'RescuerProfile',
  {
    id: {
      type: DataTypes.BIGINT.UNSIGNED,
      autoIncrement: true,
      primaryKey: true,
    },
    user_id: {
      type: DataTypes.BIGINT.UNSIGNED,
      allowNull: false,
      unique: true,
    },
    garage_name: {
      type: DataTypes.STRING(150),
      allowNull: false,
    },
    address: {
      type: DataTypes.STRING(255),
      allowNull: false,
    },
    supported_vehicle_types: {
      type: DataTypes.STRING(255),
      allowNull: false,
      defaultValue: 'MOTORCYCLE,CAR',
    },
    identity_card_number: {
      type: DataTypes.STRING(30),
      allowNull: false,
    },
    identity_card_image: {
      type: DataTypes.STRING(500),
      allowNull: true,
    },
    business_license_number: {
      type: DataTypes.STRING(50),
      allowNull: true,
    },
    business_license_image: {
      type: DataTypes.STRING(500),
      allowNull: true,
    },
    driver_license_number: {
      type: DataTypes.STRING(50),
      allowNull: true,
    },
    driver_license_image: {
      type: DataTypes.STRING(500),
      allowNull: true,
    },
    approval_status: {
      type: DataTypes.ENUM(
        appConfig.approvalStatus.PENDING,
        appConfig.approvalStatus.APPROVED,
        appConfig.approvalStatus.REJECTED
      ),
      allowNull: false,
      defaultValue: appConfig.approvalStatus.PENDING,
    },
    rejection_reason: {
      type: DataTypes.STRING(255),
      allowNull: true,
    },
    is_online: {
      type: DataTypes.BOOLEAN,
      allowNull: false,
      defaultValue: false,
    },
    current_lat: {
      type: DataTypes.DECIMAL(10, 7),
      allowNull: true,
    },
    current_lng: {
      type: DataTypes.DECIMAL(10, 7),
      allowNull: true,
    },
    service_radius_km: {
      type: DataTypes.DECIMAL(5, 2),
      allowNull: false,
      defaultValue: 15.0,
    },
    commission_rate: {
      type: DataTypes.DECIMAL(5, 2),
      allowNull: false,
      defaultValue: 15.0,
    },
    rating_avg: {
      type: DataTypes.DECIMAL(3, 2),
      allowNull: false,
      defaultValue: 5.0,
    },
    total_completed_jobs: {
      type: DataTypes.INTEGER.UNSIGNED,
      allowNull: false,
      defaultValue: 0,
    },
    approved_by: {
      type: DataTypes.BIGINT.UNSIGNED,
      allowNull: true,
    },
    approved_at: {
      type: DataTypes.DATE,
      allowNull: true,
    },
  },
  {
    tableName: 'rescuer_profiles',
    timestamps: true,
    createdAt: 'created_at',
    updatedAt: 'updated_at',
  }
);

export default RescuerProfile;
