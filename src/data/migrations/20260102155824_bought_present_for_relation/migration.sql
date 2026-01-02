/*
  Warnings:

  - A unique constraint covering the columns `[bought_present_for]` on the table `characters` will be added. If there are existing duplicate values, this will fail.

*/
-- CreateIndex
CREATE UNIQUE INDEX `characters_bought_present_for_key` ON `characters`(`bought_present_for`);

-- AddForeignKey
ALTER TABLE `characters` ADD CONSTRAINT `characters_bought_present_for_fkey` FOREIGN KEY (`bought_present_for`) REFERENCES `characters`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;
