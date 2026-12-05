import 'package:flutter_test/flutter_test.dart';
import 'package:sports_app/Cubits/LeagueCubit/league_cubit.dart';
import 'package:sports_app/Genral/Data/Models/get_League_Model.dart';
import 'package:sports_app/Genral/Data/Repository/get_League_Repo.dart';

class _FakeRepo extends GetLeagueRepo {
  _FakeRepo(this.result);

  final LeagueModel? result;

  @override
  Future<LeagueModel?> getLeague() async => result;
}

void main() {
  group('LeagueModel.fromJson', () {
    test('reads the league list', () {
      final model = LeagueModel.fromJson({
        'success': 1,
        'result': [
          {
            'league_key': 152,
            'league_name': 'Premier League',
            'country_key': 44,
            'country_name': 'England',
            'league_logo': 'https://example.com/pl.png',
            'country_logo': null,
          },
        ],
      });

      expect(model.success, 1);
      expect(model.result.length, 1);
      expect(model.result.first.leagueKey, 152);
      expect(model.result.first.leagueName, 'Premier League');
      expect(model.result.first.countryName, 'England');
      expect(model.result.first.leagueLogo, 'https://example.com/pl.png');
      expect(model.result.first.countryLogo, isNull);
    });
  });

  group('LeagueCubit', () {
    test('starts in LeagueInitial', () {
      expect(LeagueCubit().state, isA<LeagueInitial>());
    });

    test('emits loading then success when the repo returns data', () async {
      final cubit = LeagueCubit();
      cubit.leagueRepo = _FakeRepo(LeagueModel(success: 1, result: []));

      final states = expectLater(
        cubit.stream,
        emitsInOrder([isA<LeagueLoading>(), isA<LeagueSuccess>()]),
      );
      await cubit.getLeague();
      await states;
    });

    test('emits loading then error when the repo returns null', () async {
      final cubit = LeagueCubit();
      cubit.leagueRepo = _FakeRepo(null);

      final states = expectLater(
        cubit.stream,
        emitsInOrder([isA<LeagueLoading>(), isA<LeagueError>()]),
      );
      await cubit.getLeague();
      await states;
    });
  });
}
