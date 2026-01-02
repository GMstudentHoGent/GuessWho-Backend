import { Injectable, NotFoundException } from '@nestjs/common';
import {
  CharacterListResponseDto,
  CharacterResponseDto,
  CreateCharacterRequestDto,
  UpdateCharacterRequestDto,
} from './character.dto';
import { prisma } from '../data';

@Injectable()
export class CharacterService {
  async getAll(): Promise<CharacterListResponseDto> {
    const items = await prisma.character.findMany();
    return { items };
  }

  async getById(id: number): Promise<CharacterResponseDto> {
    const persoon = await prisma.character.findUnique({
      where: { id },
    });
    if (!persoon) throw new NotFoundException('Character not found');
    return persoon;
  }

  async create(data: CreateCharacterRequestDto): Promise<CharacterResponseDto> {
    const character = await prisma.character.create({
      data: {
        name: data.name,
        picture: data.picture ?? '',
        bought_present_for: data.bought_present_for ?? null,
      },
    });
    return character;
  }

  async updateById(
    id: number,
    data: UpdateCharacterRequestDto,
  ): Promise<CharacterResponseDto> {
    const character = await prisma.character.update({
      where: { id },
      data: {
        name: data.name,
        picture: data.picture ?? '',
        bought_present_for: data.bought_present_for ?? null,
      },
    });
    return character;
  }

  async deleteById(id: number): Promise<void> {
    await prisma.character.delete({ where: { id } });
  }
}
