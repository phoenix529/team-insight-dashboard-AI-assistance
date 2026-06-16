<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\LoginRequest;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{
    public function login(LoginRequest $request): JsonResponse
    {
        $credentials = $request->validated();

        $user = User::where('email', $credentials['email'])->first();

        // Strip CR/LF so a crafted email value cannot forge extra log lines.
        $logEmail = str_replace(["\r", "\n"], '', $credentials['email']);

        if ($user === null || ! Hash::check($credentials['password'], $user->password)) {
            Log::warning('Login denied', [
                'email' => $logEmail,
                'reason' => 'bad_credentials',
                'ip' => $request->ip(),
            ]);

            throw ValidationException::withMessages([
                'email' => ['The provided credentials are incorrect.'],
            ]);
        }

        // Only managers may sign in.
        if (! $user->isManager()) {
            Log::warning('Login denied', [
                'email' => $logEmail,
                'reason' => 'not_manager',
                'ip' => $request->ip(),
            ]);

            throw ValidationException::withMessages([
                'email' => ['This account does not have dashboard access.'],
            ]);
        }

        $deviceName = $credentials['device_name'] ?? 'dashboard';
        $token = $user->createToken($deviceName)->plainTextToken;

        return response()->json([
            'token' => $token,
            'user' => $this->presentUser($user),
        ]);
    }

    public function me(Request $request): JsonResponse
    {
        /** @var User $user */
        $user = $request->user();

        return response()->json([
            'user' => $this->presentUser($user),
        ]);
    }

    public function logout(Request $request): JsonResponse
    {
        /** @var User $user */
        $user = $request->user();
        $token = $user->currentAccessToken();

        if ($token !== null) {
            $token->delete();
        }

        return response()->json(['message' => 'Logged out.']);
    }

    /**
     * @return array<string, mixed>
     */
    private function presentUser(User $user): array
    {
        return [
            'id' => $user->id,
            'name' => $user->name,
            'email' => $user->email,
            'role' => $user->role,
            'team_id' => $user->team_id,
            'team' => $user->team?->name,
        ];
    }
}
