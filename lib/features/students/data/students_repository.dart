import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/students/data/mock_students_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `GET /students`, `GET /students/:id`, `GET /students/:id/progress`.
abstract interface class StudentsRepository {
  Future<Result<StudentPage>> listStudents({
    String? q,
    String? courseId,
    String? classGroupId,
    String? cursor,
    int limit = 20,
  });

  Future<Result<StudentDetail>> getStudent(String studentId);

  Future<Result<StudentProgressPage>> getStudentProgress(String studentId);
}

final studentsRepositoryProvider = Provider<StudentsRepository>(
  (ref) => MockStudentsRepository(ref.watch(mockDbProvider)),
);
