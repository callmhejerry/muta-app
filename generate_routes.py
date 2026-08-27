import re

# Read current providers and imports
with open('lib/shared/bloc_providers.dart', 'r') as f:
    content = f.read()

imports = [line for line in content.split('\n') if line.startswith('import ')]
# filter out muta_app/features/shared/service/notification_service.dart etc if needed

# Define user blocs and coach blocs
user_blocs = [
    'HomeBloc', 'HealthNuggetBloc', 'WeeklyChallengeBloc', 'DailyChallengeBloc',
    'RecommendDietBloc', 'RecommendedWorkoutPlansBloc', 'UserBottomNavigationBloc',
    'DietScreenBloc', 'WorkoutScreenBloc', 'AnalysisScreenBloc', 'WeightTrendBloc',
    'PaymentSubscriptionBloc', 'ManageSubcriptionBloc', 'RecommendDietPlanBloc',
    'RecommendWorkoutBloc', 'NotificationReminderBloc',
    'MutaStoreBloc', 'OrderBloc', 'CartBloc', 'FavoriteProductBloc',
    'ForumBloc', 'NotificationBloc', 'ChatListBloc', 'CallBloc',
    'ForumSyncBloc', 'PrivateChatSyncBloc', 'CustomerSupportBloc'
]

coach_blocs = [
    'CoachNavigationBloc', 'CoachOverviewBloc', 'CoachPerformanceBloc', 'CoachStatsBloc',
    'CoachRecommendedDietPlanBloc', 'CoachRecommendedWorkoutPlanBloc',
    'MutaStoreBloc', 'OrderBloc', 'CartBloc', 'FavoriteProductBloc',
    'ForumBloc', 'NotificationBloc', 'ChatListBloc', 'CallBloc',
    'ForumSyncBloc', 'PrivateChatSyncBloc', 'CustomerSupportBloc'
]

def extract_bloc_provider(bloc_name):
    # Regex to find BlocProvider( ... return BlocName( ... ); }, )
    pattern = r'BlocProvider\s*\([\s\S]*?' + bloc_name + r'\s*\([\s\S]*?\)(?:;|\s)*\}\s*,\s*\)'
    match = re.search(pattern, content)
    if match: return match.group(0)
    
    # Try alternate format: BlocProvider(create: (context) => BlocName(...)),
    pattern2 = r'BlocProvider\s*\(\s*create:\s*\(context\)\s*=>\s*' + bloc_name + r'\s*\([\s\S]*?\)\s*,\s*\)'
    match2 = re.search(pattern2, content)
    if match2: return match2.group(0)
    
    # Try format with lazy: false
    pattern3 = r'BlocProvider\s*\(\s*lazy:\s*false,\s*create:\s*\(context\)\s*=>\s*' + bloc_name + r'\s*\([\s\S]*?\)\s*,\s*\)'
    match3 = re.search(pattern3, content)
    if match3: return match3.group(0)
    
    return f"// ERROR: Could not extract {bloc_name}"

user_providers = ",\n        ".join([extract_bloc_provider(b) for b in user_blocs])
coach_providers = ",\n        ".join([extract_bloc_provider(b) for b in coach_blocs])

print(f"Extracted {len(user_blocs)} user providers and {len(coach_blocs)} coach providers.")

with open('user_providers.txt', 'w') as f:
    f.write(user_providers)

with open('coach_providers.txt', 'w') as f:
    f.write(coach_providers)
