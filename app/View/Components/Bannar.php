<?php

namespace App\View\Components;

use Closure;
use Illuminate\Contracts\View\View;
use Illuminate\View\Component;

class Bannar extends Component
{
    public $image;
    public $title;
    public $highlight;
    public $breadcrumbs;

    public function __construct($image = null, $title, $highlight = null, $breadcrumbs = [])
    {
        $this->image = $image;
        $this->title = $title;
        $this->highlight = $highlight;
        $this->breadcrumbs = $breadcrumbs;
    }

    /**
     * Get the view / contents that represent the component.
     */
    public function render(): View|Closure|string
    {
        return view('frontend.page.components.bannar');
    }
}
