import { DatabaseUnavailableException } from "@roastery/terroir/exceptions/infra";
import { PrismaClient } from "./generated/prisma/client";
import { PrismaPg } from "@prisma/adapter-pg";

export async function connectPrisma(
    connectionString: string,
): Promise<PrismaClient> {
    const adapter = new PrismaPg({ connectionString });

    const prisma = new PrismaClient({
        adapter,
        log: ["query", "error"],
    });

    try {
        await prisma.$connect();
        return prisma;
    } catch {
        throw new DatabaseUnavailableException("models-adapter@boot");
    }
}
