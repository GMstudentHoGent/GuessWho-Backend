import { PrismaClient } from '@prisma/client';

export const prisma = new PrismaClient();

export async function initializeData() {
  console.log('Initializing connection to the database');

  await prisma.$connect();

  console.log('Succesfully connected to the database');
}

export async function shutdownData() {
  console.log('Shutting down database connection');

  await prisma?.$disconnect();

  console.log('Database connection closed');
}
