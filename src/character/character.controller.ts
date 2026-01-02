import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  HttpStatus,
  Param,
  Post,
  Put,
} from '@nestjs/common';
import {
  CharacterListResponseDto,
  CharacterResponseDto,
  CreateCharacterRequestDto,
  UpdateCharacterRequestDto,
} from './character.dto';
import { CharacterService } from './character.service';

@Controller('characters')
export class CharacterController {
  constructor(private readonly characterService: CharacterService) {}

  @Get()
  async getAllCharacters(): Promise<CharacterListResponseDto> {
    return await this.characterService.getAll();
  }

  @Get(':id')
  async getCharacterById(
    @Param('id') id: string,
  ): Promise<CharacterResponseDto> {
    return await this.characterService.getById(Number(id));
  }

  @Post()
  @HttpCode(HttpStatus.CREATED)
  async createCharacter(
    @Body() createCharacterDto: CreateCharacterRequestDto,
  ): Promise<CharacterResponseDto> {
    return await this.characterService.create(createCharacterDto);
  }

  @Put(':id')
  async updateCharacterById(
    @Param('id') id: string,
    @Body() updateCharacterDto: UpdateCharacterRequestDto,
  ): Promise<CharacterResponseDto> {
    return await this.characterService.updateById(
      Number(id),
      updateCharacterDto,
    );
  }

  @Delete(':id')
  async deleteCharacterById(@Param('id') id: string): Promise<void> {
    return await this.characterService.deleteById(Number(id));
  }
}
