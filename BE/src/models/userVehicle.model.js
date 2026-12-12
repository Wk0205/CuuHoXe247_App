import { DataTypes } from 'sequelize';
import sequelize from '../config/database.js';

const UserVehicle = sequelize.define(
  'UserVehicle',
  {
    id: {
      type: DataTypes.BIGINT.UNSIGNED,
      autoIncrement: true,
      primaryKey: true,
    },
    user_id: {
      type: DataTypes.BIGINT.UNSIGNED,
      allowNull: false,
    },
    vehicle_type_id: {
      type: DataTypes.BIGINT.UNSIGNED,
      allowNull: false,
    },
    license_plate: {
      type: DataTypes.STRING(30),
      allowNull: false,
    },
    brand: {
      type: DataTypes.STRING(80),
      allowNull: false,
    },
    model: {
      type: DataTypes.STRING(100),
      allowNull: false,
    },
    color: {
      type: DataTypes.STRING(50),
      allowNull: true,
    },
    manufacture_year: {
      type: DataTypes.SMALLINT.UNSIGNED,
      allowNull: true,
    },
    is_default: {
      type: DataTypes.BOOLEAN,
      allowNull: false,
      defaultValue: false,
    },
  },
  {
    tableName: 'user_vehicles',
    timestamps: true,
    createdAt: 'created_at',
    updatedAt: 'updated_at',
  }
);

export default UserVehicle;
