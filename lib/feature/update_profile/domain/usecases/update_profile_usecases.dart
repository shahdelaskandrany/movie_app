import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movies/feature/update_profile/data/models/update_model_response.dart';
import 'package:movies/feature/update_profile/data/models/update_profile_request.dart';
import 'package:movies/feature/update_profile/domain/repositry/update_profile_repo.dart';

import '../../../../core/error_handling/falliures.dart';

@injectable
class UpdateProfileUseCases {
  UpdateProfileRepo updateProfileRepo;

  UpdateProfileUseCases(this.updateProfileRepo);

  Future<Either<MovieFailure, UpdateModelResponse>> updateCall(
    UpdateProfileRequest request,
  ) {
    print("==============Request Use Case======$request");
    return updateProfileRepo.update(request);
  }
}
