import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/contribution.dart';
import 'package:cause_explorer/model/kindred_cause.dart'
    show waterImg, schoolImg, forestImg, clinicImg;

class ContributionRepository {
  Future<ApiResult<List<Contribution>>> fetchContributions() async =>
      const Success<List<Contribution>>([
        Contribution(
          causeTitle: 'Clean Water for Turkana',
          date: 'Dec 18, 2026',
          reference: 'KND-2026-8419',
          status: 'Successful',
          amount: 50,
          causeImage: waterImg,
        ),
        Contribution(
          causeTitle: 'Solar Classrooms Initiative',
          date: 'Dec 19, 2026',
          reference: 'KND-2026-8455',
          status: 'Pending',
          amount: 35,
          causeImage: schoolImg,
        ),
        Contribution(
          causeTitle: 'Reforest Amazonia',
          date: 'Nov 28, 2026',
          reference: 'KND-2026-7902',
          status: 'Successful',
          amount: 100,
          causeImage: forestImg,
        ),
        Contribution(
          causeTitle: 'Mobile Maternal Clinics',
          date: 'Nov 14, 2026',
          reference: 'KND-2026-7611',
          status: 'Failed',
          amount: 25,
          causeImage: clinicImg,
        ),
      ]);
}
