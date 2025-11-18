<?php

class ValidClass
{
    public function validMethod()
    {
        return "This is valid PHP code";
    }

    public function anotherMethod($param)
    {
        if ($param > 0) {
            return $param * 2;
        }
        return 0;
    }
}
