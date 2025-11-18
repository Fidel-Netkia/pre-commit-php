<?php

namespace App\Test;

class AnotherValidClass
{
    private $property;

    public function __construct()
    {
        $this->property = "test";
    }

    public function getProperty()
    {
        return $this->property;
    }
}
