import { PrismaPg } from "@prisma/adapter-pg";
import {
  PrismaClient,
  ApplicationStatus,
} from "../src/generated/prisma/client";

process.loadEnvFile();

const prisma = new PrismaClient({
  adapter: new PrismaPg({ connectionString: process.env.DATABASE_URL }),
});

async function main() {
  await prisma.user.deleteMany();

  const user = await prisma.user.create({
    data: {
      email: "alice@example.com",
      name: "Alice",
      companies: {
        create: [
          {
            name: "Acme",
            website: "https://www.jobsacme.fr/",
            city: "Bordeaux",
          },
          {
            name: "Globex",
            website: "https://emplois.globex.com/",
            city: "Paris",
          },
          {
            name: "Initech",
            website: "https://jobs.initech.com/",
            city: "Bruxelles",
          },
        ],
      },
    },
    include: { companies: true },
  });

  const [acme, globex, initech] = user.companies;

  await prisma.application.create({
    data: {
      position: "Développeur front-end",
      user_id: user.id,
      company_id: acme.id,
    },
  });

  await prisma.application.create({
    data: {
      position: "Développeur front-end sénior",
      user_id: user.id,
      company_id: acme.id,
      status: ApplicationStatus.APPLIED,
      notes: {
        create: [
          { content: "Offre très intéressante qui correspond à mes objectifs" },
        ],
      },
    },
  });

  await prisma.application.create({
    data: {
      position: "Développeur front-end",
      user_id: user.id,
      company_id: globex.id,
    },
  });

  await prisma.application.create({
    data: {
      position: "Développeur front-end sénior",
      user_id: user.id,
      company_id: globex.id,
      status: ApplicationStatus.INTERVIEW,
      notes: {
        create: [{ content: "Poser question sur package" }],
      },
    },
  });

  await prisma.application.create({
    data: {
      position: "Développeur full-stack",
      user_id: user.id,
      company_id: initech.id,
    },
  });

  await prisma.application.create({
    data: {
      position: "Développeur full-stack médior",
      user_id: user.id,
      company_id: initech.id,
      status: ApplicationStatus.OFFER,
      notes: {
        create: [
          { content: "Montrer mon projet Github" },
          { content: "Recruteur intéressé par mon projet Github" },
        ],
      },
    },
  });
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(() => prisma.$disconnect());
