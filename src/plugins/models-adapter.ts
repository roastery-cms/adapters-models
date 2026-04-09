import { connectPrisma } from "@/connect-prisma";
import { barista } from "@roastery/barista";

export async function modelsAdapter(connectionString: string) {
    const prisma = await connectPrisma(connectionString);

    return barista().decorate("modelsPrismaClient", prisma);
}
