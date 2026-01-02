import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
  await prisma.character.createMany({
    data: [
      {
    id: 1,
    name: 'Alice',
    picture: '',
  },
  {
    id: 2,
    name: 'Bart',
    picture: '',
  },
  {
    id: 3,
    name: 'Charles',
    picture: "",
  },
  {
    id: 4,
    name: 'David',
    picture: "",
  },
  {
    id: 5,
    name: 'Eva',
    picture: "",
  },
  {
    id: 6,
    name: 'Fara',
    picture: "",
  },
    ],
  });
}

main()
  .then(async () => {
    await prisma.$disconnect();
  })
  .catch(async (e) => {
    console.error(e);
    await prisma.$disconnect();
    process.exit(1);
  });