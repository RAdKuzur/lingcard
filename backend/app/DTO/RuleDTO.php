<?php

namespace App\DTO;

class RuleDTO implements BaseDTO
{
    public ?int $id = null;
    public ?string $language = null;
    public ?string $targetLanguage = null;
    public ?int $number = null;
    public ?string $title = null;
    public ?string $content = null;
    public function __construct(
        ?int $id = null,
        ?string $language = null,
        ?string $targetLanguage = null,
        ?int $number = null,
        ?string $title = null,
        ?string $content = null
    )
    {
        $this->id = $id;
        $this->language = $language;
        $this->targetLanguage = $targetLanguage;
        $this->number = $number;
        $this->title = $title;
        $this->content = $content;
    }
    public function toArray() : array {
        return [
            'id' => $this->id,
            'language' => $this->language,
            'target_language' => $this->targetLanguage,
            'number' => $this->number,
            'title' => $this->title,
            'content' => $this->content
        ];
    }
}
