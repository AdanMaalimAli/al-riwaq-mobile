import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/students/data/mock_students_repository.dart';

/// The mock with a small [pageSize], recorded calls, and a [failure] to
/// return while it is set.
class FakeStudents extends MockStudentsRepository {
  new(super.db, {this.pageSize, this.empty = false, super.latency = .zero});

  final int? pageSize;
  final bool empty;
  Failure? failure;
  final calls = <({String? q, String? courseId, String? cursor})>[];

  @override
  Future<Result<StudentPage>> listStudents({
    String? q,
    String? courseId,
    String? classGroupId,
    String? cursor,
    int limit = 20,
  }) async {
    calls.add((q: q, courseId: courseId, cursor: cursor));
    if (failure case final f?) return Err(f);
    if (empty) {
      return Ok(StudentPage(items: const [], nextCursor: null, total: 0));
    }
    return await super.listStudents(
      q: q,
      courseId: courseId,
      classGroupId: classGroupId,
      cursor: cursor,
      limit: pageSize ?? limit,
    );
  }

  @override
  Future<Result<StudentDetail>> getStudent(String studentId) async {
    if (failure case final f?) return Err(f);
    return await super.getStudent(studentId);
  }
}
