-- CreateTable
CREATE TABLE "ModelType" (
    "id" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL,
    "updatedAt" TIMESTAMP(3),
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "schema" TEXT NOT NULL,

    CONSTRAINT "ModelType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Model" (
    "id" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL,
    "updatedAt" TIMESTAMP(3),
    "modelTypeId" TEXT NOT NULL,
    "data" JSONB NOT NULL,

    CONSTRAINT "Model_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "ModelType_name_key" ON "ModelType"("name");

-- CreateIndex
CREATE UNIQUE INDEX "ModelType_slug_key" ON "ModelType"("slug");

-- CreateIndex
CREATE INDEX "ModelType_slug_idx" ON "ModelType"("slug");

-- CreateIndex
CREATE INDEX "Model_modelTypeId_idx" ON "Model"("modelTypeId");

-- AddForeignKey
ALTER TABLE "Model" ADD CONSTRAINT "Model_modelTypeId_fkey" FOREIGN KEY ("modelTypeId") REFERENCES "ModelType"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
