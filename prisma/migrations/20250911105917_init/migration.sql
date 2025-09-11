-- CreateTable
CREATE TABLE "public"."User" (
    "id" TEXT NOT NULL,
    "nome" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "senhaHash" TEXT NOT NULL,
    "casalId" TEXT,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Couple" (
    "id" TEXT NOT NULL,
    "nome1" TEXT NOT NULL,
    "nome2" TEXT NOT NULL,
    "link1" TEXT NOT NULL,
    "link2" TEXT NOT NULL,

    CONSTRAINT "Couple_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Photo" (
    "id" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "dataEnvio" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "casalId" TEXT NOT NULL,

    CONSTRAINT "Photo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Subscription" (
    "id" TEXT NOT NULL,
    "casalId" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "dataInicio" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "dataExpiracao" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Subscription_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "public"."User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Couple_link1_key" ON "public"."Couple"("link1");

-- CreateIndex
CREATE UNIQUE INDEX "Couple_link2_key" ON "public"."Couple"("link2");

-- CreateIndex
CREATE UNIQUE INDEX "Subscription_casalId_key" ON "public"."Subscription"("casalId");

-- AddForeignKey
ALTER TABLE "public"."User" ADD CONSTRAINT "User_casalId_fkey" FOREIGN KEY ("casalId") REFERENCES "public"."Couple"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Photo" ADD CONSTRAINT "Photo_casalId_fkey" FOREIGN KEY ("casalId") REFERENCES "public"."Couple"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Subscription" ADD CONSTRAINT "Subscription_casalId_fkey" FOREIGN KEY ("casalId") REFERENCES "public"."Couple"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
