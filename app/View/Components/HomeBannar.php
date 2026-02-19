<?php

namespace App\View\Components;

use Closure;
use Illuminate\Contracts\View\View;
use Illuminate\View\Component;

class HomeBannar extends Component
{
    public $image;
    public $title;

    public $highlight;

    public $subtitle;

    public $description;

    public $primaryText;

    public $primaryLink;

    public $secondaryText;

    public $secondaryLink;

    public function __construct(
        $image = null,
        $title,
        $highlight,
        $subtitle,
        $description,
        $primaryText = null,
        $primaryLink = null,
        $secondaryText = null,
        $secondaryLink = null
    ) {
        $this->image = $image;
        $this->title = $title;
        $this->highlight = $highlight;
        $this->subtitle = $subtitle;
        $this->description = $description;
        $this->primaryText = $primaryText;
        $this->primaryLink = $primaryLink;
        $this->secondaryText = $secondaryText;
        $this->secondaryLink = $secondaryLink;
    }

    /**
     * Get the view / contents that represent the component.
     */
    public function render(): View|Closure|string
    {
        return view('frontend.page.components.home-bannar');
    }
}
