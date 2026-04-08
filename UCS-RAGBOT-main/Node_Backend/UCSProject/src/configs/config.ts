import dotenv from 'dotenv';

dotenv.config();

interface Config {
  port: number;
  Db_connection: string;
  api_resend:String;
  JWT_SECRET:string;
  Session_secret:string;
  JWT_ADMIN_SECRET:string;
}

const config: Config = {
  port: process.env.PORT ? Number(process.env.PORT) : 3000,
  Db_connection: process.env.Db_connection || 'postgresql://postgres:password@localhost:5432/usc_ragbot',
  api_resend: process.env.api_resend || 'your_resend_api_key',
  JWT_SECRET: process.env.JWT_SECRET || 'your_jwt_secret_key_here',
  Session_secret: process.env.Session_secret || 'your_session_secret_key_here',
  JWT_ADMIN_SECRET: process.env.JWT_ADMIN_SECRET || 'your_admin_jwt_secret_key_here',
};

export default config; 