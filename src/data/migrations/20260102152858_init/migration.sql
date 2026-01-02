-- CreateTable
CREATE TABLE `personen` (
    `id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(25) NOT NULL,
    `picture` VARCHAR(25) NOT NULL,
    `bought_present_for` INTEGER UNSIGNED NULL,

    UNIQUE INDEX `personen_id_key`(`id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `messages` (
    `id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
    `fromId` INTEGER UNSIGNED NOT NULL,
    `toId` INTEGER UNSIGNED NOT NULL,
    `message` TEXT NOT NULL,
    `timestamp` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `read` BOOLEAN NOT NULL DEFAULT false,

    INDEX `messages_fromId_toId_idx`(`fromId`, `toId`),
    INDEX `messages_timestamp_idx`(`timestamp`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `questions` (
    `id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
    `question` VARCHAR(255) NOT NULL,

    UNIQUE INDEX `questions_id_key`(`id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `answers` (
    `characterId` INTEGER UNSIGNED NOT NULL,
    `questionId` INTEGER UNSIGNED NOT NULL,
    `answer` VARCHAR(191) NOT NULL,

    PRIMARY KEY (`characterId`, `questionId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `selected_characters` (
    `id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
    `characterId` INTEGER UNSIGNED NOT NULL,
    `userId` INTEGER UNSIGNED NOT NULL,
    `selected` BOOLEAN NOT NULL,

    UNIQUE INDEX `selected_characters_userId_characterId_key`(`userId`, `characterId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `messages` ADD CONSTRAINT `messages_fromId_fkey` FOREIGN KEY (`fromId`) REFERENCES `personen`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `messages` ADD CONSTRAINT `messages_toId_fkey` FOREIGN KEY (`toId`) REFERENCES `personen`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `answers` ADD CONSTRAINT `answers_characterId_fkey` FOREIGN KEY (`characterId`) REFERENCES `personen`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `answers` ADD CONSTRAINT `answers_questionId_fkey` FOREIGN KEY (`questionId`) REFERENCES `questions`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `selected_characters` ADD CONSTRAINT `selected_characters_characterId_fkey` FOREIGN KEY (`characterId`) REFERENCES `personen`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `selected_characters` ADD CONSTRAINT `selected_characters_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `personen`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
