<?php

namespace App\Http\Controllers;

use App\Models\BookingEnrollment;
use Illuminate\Support\Facades\Auth;

class InstructorController extends Controller
{
    public function getAssignedStudents()
    {
        $instructor = Auth::user();

        $students = BookingEnrollment::with(['course:id,title'])
            ->where('instructor_id', $instructor->id)
            ->orderBy('date_booked')
            ->orderBy('time_booked')
            ->get();

        return response()->json([
            'students' => $students,
            'total' => $students->count(),
        ]);
    }

    public function getAllStudents()
    {
        $students = BookingEnrollment::with(['course:id,title', 'instructor:id,name'])
            ->whereNotNull('instructor_id')
            ->orderBy('date_booked')
            ->orderBy('time_booked')
            ->get();

        return response()->json([
            'students' => $students,
            'total' => $students->count(),
        ]);
    }
}
