export class CreateCharacterRequestDto {
  name: string;
  picture: string | null;
  bought_present_for: number | null;
}

export class UpdateCharacterRequestDto extends CreateCharacterRequestDto {}

export class CharacterResponseDto extends CreateCharacterRequestDto {
  id: number;
}

export class CharacterListResponseDto {
  items: CharacterResponseDto[];
}
