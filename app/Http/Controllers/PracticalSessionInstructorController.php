<?php

namespace App\Http\Controllers;

use App\Models\PracticalSessionInstructor;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;

class PracticalSessionInstructorController extends Controller
{
    public function index()
    {
        $records = PracticalSessionInstructor::with('instructor:id,name')->get();

        return response()->json([
            'sessions' => $this->formatSessions($records),
        ]);
    }

    public function adminIndex()
    {
        $records = PracticalSessionInstructor::with('instructor:id,name')->get();

        return response()->json([
            'sessions' => $this->formatSessions($records),
        ]);
    }

    public function update(Request $request, $session)
    {
        $sessionKey = strtolower($session);
        if (!in_array($sessionKey, ['morning', 'afternoon'], true)) {
            return response()->json([
                'message' => 'Invalid session.',
            ], 422);
        }

        $validator = Validator::make($request->all(), [
            'instructor_id' => [
                'nullable',
                Rule::exists('users', 'id')->where('role', 'instructor'),
            ],
        ]);

        if ($validator->fails()) {
            return response()->json([
                'message' => 'Validation failed',
                'errors' => $validator->errors(),
            ], 422);
        }

        $record = PracticalSessionInstructor::updateOrCreate(
            ['session' => $sessionKey],
            ['instructor_id' => $request->input('instructor_id')]
        );

        $record->load('instructor:id,name');

        return response()->json([
            'message' => 'Session instructor updated.',
            'session' => $sessionKey,
            'instructor' => $record->instructor ? [
                'id' => $record->instructor->id,
                'name' => $record->instructor->name,
            ] : null,
        ]);
    }

    public function instructors()
    {
        $instructors = User::where('role', 'instructor')
            ->orderBy('name')
            ->get(['id', 'name']);

        return response()->json([
            'instructors' => $instructors,
        ]);
    }

    private function formatSessions($records)
    {
        $sessions = [
            'morning' => null,
            'afternoon' => null,
        ];

        foreach ($records as $record) {
            if (!array_key_exists($record->session, $sessions)) {
                continue;
            }

            $sessions[$record->session] = $record->instructor ? [
                'id' => $record->instructor->id,
                'name' => $record->instructor->name,
            ] : null;
        }

        return $sessions;
    }
}
