<?php

namespace App\Helpers;

use App\Models\Token;
use App\Models\User;
use Tymon\JWTAuth\Facades\JWTAuth;

class AuthHelper
{
    public static function user() : User|null {
        $token = request()->cookie('access_token') ?? request()->cookie('refresh_token');
        JWTAuth::setToken($token);
        $payload = JWTAuth::getPayload();

        $data = $payload->toArray()["username"];
        $user = User::where(['name' => $data])->first();
        return $user;
    }
}
