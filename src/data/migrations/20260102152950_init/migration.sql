/*
  Warnings:

  - You are about to drop the `personen` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE `answers` DROP FOREIGN KEY `answers_characterId_fkey`;

-- DropForeignKey
ALTER TABLE `messages` DROP FOREIGN KEY `messages_fromId_fkey`;

-- DropForeignKey
ALTER TABLE `messages` DROP FOREIGN KEY `messages_toId_fkey`;

-- DropForeignKey
ALTER TABLE `selected_characters` DROP FOREIGN KEY `selected_characters_characterId_fkey`;

-- DropForeignKey
ALTER TABLE `selected_characters` DROP FOREIGN KEY `selected_characters_userId_fkey`;

-- DropIndex
DROP INDEX `messages_toId_fkey` ON `messages`;

-- DropIndex
DROP INDEX `selected_characters_characterId_fkey` ON `selected_characters`;

-- DropTable
DROP TABLE `personen`;

-- CreateTable
CREATE TABLE `characters` (
    `id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(25) NOT NULL,
    `picture` VARCHAR(25) NOT NULL,
    `bought_present_for` INTEGER UNSIGNED NULL,

    UNIQUE INDEX `characters_id_key`(`id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `messages` ADD CONSTRAINT `messages_fromId_fkey` FOREIGN KEY (`fromId`) REFERENCES `characters`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `messages` ADD CONSTRAINT `messages_toId_fkey` FOREIGN KEY (`toId`) REFERENCES `characters`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `answers` ADD CONSTRAINT `answers_characterId_fkey` FOREIGN KEY (`characterId`) REFERENCES `characters`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `selected_characters` ADD CONSTRAINT `selected_characters_characterId_fkey` FOREIGN KEY (`characterId`) REFERENCES `characters`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `selected_characters` ADD CONSTRAINT `selected_characters_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `characters`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
