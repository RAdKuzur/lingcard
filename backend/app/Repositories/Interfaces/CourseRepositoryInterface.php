<?php

namespace App\Repositories\Interfaces;

interface CourseRepositoryInterface extends BaseRepositoryInterface
{
    public function getOldLearningWords($userId);
    public function updateUserCourses($userId, $data);
    public function getByStatus($status, $userId ,$page, $limit, $search);
    public function countByStatus($status, $userId, $search);
    public function countUserStats($userId, $status);
    public function deleteProgress($userId);
    public function deleteWordProgress($courseId);
    public function getRepeatWords($userId);
    public function countRepeatWords($userId);
    public function getCoursesByStatus($userId, array $statuses);
    public function countCoursesByStatus($userId, array $statuses);
    public function getCourseByWordTranslationIdAndUserId($wordTranslationId, $userId);
}
