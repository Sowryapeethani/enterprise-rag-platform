-- AlterTable
ALTER TABLE "DocumentVersion" ADD COLUMN     "processingError" TEXT;
-- CreateTable
CREATE TABLE "OrganizationDefaultAccessPolicy" (
    "id" TEXT NOT NULL,
    "organizationId" TEXT NOT NULL,
    "subjectType" "DocumentAccessSubjectType" NOT NULL,
    "subjectOrganizationId" TEXT,
    "subjectUnitId" TEXT,
    "subjectRole" "Role",
    "subjectUserId" TEXT,
    "action" "DocumentAccessAction" NOT NULL,
    "effect" "DocumentAccessEffect" NOT NULL DEFAULT 'ALLOW',
    "scope" "DocumentAccessScope",
    "validFrom" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "validUntil" TIMESTAMP(3),
    "grantedById" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "revokedAt" TIMESTAMP(3),
    "revokedById" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    CONSTRAINT "OrganizationDefaultAccessPolicy_pkey" PRIMARY KEY ("id")
);
-- CreateIndex
CREATE INDEX "OrganizationDefaultAccessPolicy_organizationId_idx" ON "OrganizationDefaultAccessPolicy"("organizationId");
-- CreateIndex
CREATE INDEX "OrganizationDefaultAccessPolicy_subjectType_idx" ON "OrganizationDefaultAccessPolicy"("subjectType");
-- CreateIndex
CREATE INDEX "OrganizationDefaultAccessPolicy_subjectOrganizationId_idx" ON "OrganizationDefaultAccessPolicy"("subjectOrganizationId");
-- CreateIndex
CREATE INDEX "OrganizationDefaultAccessPolicy_subjectUnitId_idx" ON "OrganizationDefaultAccessPolicy"("subjectUnitId");
-- CreateIndex
CREATE INDEX "OrganizationDefaultAccessPolicy_subjectRole_idx" ON "OrganizationDefaultAccessPolicy"("subjectRole");
-- CreateIndex
CREATE INDEX "OrganizationDefaultAccessPolicy_subjectUserId_idx" ON "OrganizationDefaultAccessPolicy"("subjectUserId");
-- CreateIndex
CREATE INDEX "OrganizationDefaultAccessPolicy_action_idx" ON "OrganizationDefaultAccessPolicy"("action");
-- CreateIndex
CREATE INDEX "OrganizationDefaultAccessPolicy_isActive_idx" ON "OrganizationDefaultAccessPolicy"("isActive");
-- CreateIndex
CREATE INDEX "OrganizationDefaultAccessPolicy_validUntil_idx" ON "OrganizationDefaultAccessPolicy"("validUntil");
-- AddForeignKey
ALTER TABLE "OrganizationDefaultAccessPolicy" ADD CONSTRAINT "OrganizationDefaultAccessPolicy_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;
-- AddForeignKey
ALTER TABLE "OrganizationDefaultAccessPolicy" ADD CONSTRAINT "OrganizationDefaultAccessPolicy_subjectOrganizationId_fkey" FOREIGN KEY ("subjectOrganizationId") REFERENCES "Organization"("id") ON DELETE CASCADE ON UPDATE CASCADE;
-- AddForeignKey
ALTER TABLE "OrganizationDefaultAccessPolicy" ADD CONSTRAINT "OrganizationDefaultAccessPolicy_subjectUnitId_fkey" FOREIGN KEY ("subjectUnitId") REFERENCES "OrganizationUnit"("id") ON DELETE CASCADE ON UPDATE CASCADE;
-- AddForeignKey
ALTER TABLE "OrganizationDefaultAccessPolicy" ADD CONSTRAINT "OrganizationDefaultAccessPolicy_subjectUserId_fkey" FOREIGN KEY ("subjectUserId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
-- AddForeignKey
ALTER TABLE "OrganizationDefaultAccessPolicy" ADD CONSTRAINT "OrganizationDefaultAccessPolicy_grantedById_fkey" FOREIGN KEY ("grantedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
-- AddForeignKey
ALTER TABLE "OrganizationDefaultAccessPolicy" ADD CONSTRAINT "OrganizationDefaultAccessPolicy_revokedById_fkey" FOREIGN KEY ("revokedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
