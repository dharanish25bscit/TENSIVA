import 'package:flutter/material.dart';

import '../models/tense_models.dart';

const List<PracticeTopic> kPracticeTopics = [
  PracticeTopic(
    id: 'daily_life',
    title: 'Daily Routine & Life',
    subtitle: 'Habits, schedules, and actions right now',
    icon: Icons.wb_twilight_rounded,
    color: Color(0xFF6C4FE0),
  ),
  PracticeTopic(
    id: 'work',
    title: 'Work & Meetings',
    subtitle: 'Updates, deadlines, and polite requests',
    icon: Icons.work_outline_rounded,
    color: Color(0xFF3D8BFF),
  ),
  PracticeTopic(
    id: 'travel',
    title: 'Travel & Stories',
    subtitle: 'Past trips, interruptions, and bookings',
    icon: Icons.flight_takeoff_rounded,
    color: Color(0xFF0E9F84),
  ),
  PracticeTopic(
    id: 'conversations',
    title: 'Everyday Conversations',
    subtitle: 'Friends, dining, plans, and quick replies',
    icon: Icons.chat_bubble_outline_rounded,
    color: Color(0xFFE07A3D),
  ),
];

const List<PracticeQuestion> kPracticeQuestions = [
  // Daily Routine & Life
  PracticeQuestion(
    id: 'q1',
    tenseId: 'present_simple',
    topicId: 'daily_life',
    situation: 'Morning Habit',
    prompt: 'Riya usually ____ her emails before breakfast.',
    options: ['check', 'checks', 'is checking', 'checked'],
    correctIndex: 1,
    explanation: '"Usually" signals a daily habit (Simple Present). With "Riya" (she), add -s → "checks".',
  ),
  PracticeQuestion(
    id: 'q2',
    tenseId: 'present_continuous',
    topicId: 'daily_life',
    situation: 'Right Now',
    prompt: 'Please keep your voice down; the baby ____ right now.',
    options: ['sleeps', 'slept', 'is sleeping', 'has slept'],
    correctIndex: 2,
    explanation: '"Right now" means the action is happening at this moment → Present Continuous ("is sleeping").',
  ),
  PracticeQuestion(
    id: 'q3',
    tenseId: 'present_perfect_continuous',
    topicId: 'daily_life',
    situation: 'Duration Until Now',
    prompt: 'It ____ since early this morning, and the streets are flooded.',
    options: ['rains', 'is raining', 'has been raining', 'rained'],
    correctIndex: 2,
    explanation: '"Since" + ongoing action until now uses Present Perfect Continuous ("has been raining").',
  ),
  PracticeQuestion(
    id: 'q4',
    tenseId: 'past_continuous',
    topicId: 'daily_life',
    situation: 'Interrupted Action',
    prompt: 'I ____ dinner when the power suddenly went out.',
    options: ['cooked', 'was cooking', 'have cooked', 'am cooking'],
    correctIndex: 1,
    explanation: 'The longer background action ("was cooking") is interrupted by the shorter event ("went out").',
  ),
  PracticeQuestion(
    id: 'q5',
    tenseId: 'future_continuous',
    topicId: 'daily_life',
    situation: 'Tomorrow Morning',
    prompt: 'Don\'t call me at 8 AM tomorrow; I ____ to the office.',
    options: ['drive', 'will drive', 'will be driving', 'drove'],
    correctIndex: 2,
    explanation: 'An action in progress at a specific future clock time uses Future Continuous ("will be driving").',
  ),
  PracticeQuestion(
    id: 'q6',
    tenseId: 'past_perfect_continuous',
    topicId: 'daily_life',
    situation: 'Explaining a Past State',
    prompt: 'He felt exhausted because he ____ in the garden all afternoon.',
    options: ['had been working', 'has been working', 'works', 'will work'],
    correctIndex: 0,
    explanation: 'Continuous effort before a past state ("felt exhausted") uses Past Perfect Continuous.',
  ),

  // Work & Meetings
  PracticeQuestion(
    id: 'q7',
    tenseId: 'present_perfect',
    topicId: 'work',
    situation: 'Project Update',
    prompt: 'I ____ the slide deck, so it is ready for your review now.',
    options: ['finish', 'finished', 'have finished', 'am finishing'],
    correctIndex: 2,
    explanation: 'Past completion with a direct result in the present uses Present Perfect ("have finished").',
  ),
  PracticeQuestion(
    id: 'q8',
    tenseId: 'future_perfect',
    topicId: 'work',
    situation: 'Friday Deadline',
    prompt: 'By 5 PM Friday, the team ____ all the user interviews.',
    options: ['will complete', 'will have completed', 'completed', 'is completing'],
    correctIndex: 1,
    explanation: '"By 5 PM Friday" points to completion before a deadline → Future Perfect ("will have completed").',
  ),
  PracticeQuestion(
    id: 'q9',
    tenseId: 'future_simple',
    topicId: 'work',
    situation: 'Quick Promise',
    prompt: 'Good catch! I ____ that typo in the proposal right away.',
    options: ['fix', 'fixed', 'will fix', 'have fixed'],
    correctIndex: 2,
    explanation: 'Spontaneous decisions and quick promises use Simple Future ("will fix").',
  ),
  PracticeQuestion(
    id: 'q10',
    tenseId: 'past_perfect',
    topicId: 'work',
    situation: 'Earlier Step',
    prompt: 'She ____ every number twice before she emailed the report.',
    options: ['had checked', 'has checked', 'checks', 'is checking'],
    correctIndex: 0,
    explanation: 'The earlier of two past actions uses Past Perfect ("had checked") before "emailed".',
  ),
  PracticeQuestion(
    id: 'q11',
    tenseId: 'future_perfect_continuous',
    topicId: 'work',
    situation: 'Work Anniversary',
    prompt: 'By next month, Arun ____ at this company for five years.',
    options: ['will work', 'will be working', 'will have been working', 'has worked'],
    correctIndex: 2,
    explanation: 'A future milestone ("By next month") plus duration ("for five years") uses Future Perfect Continuous.',
  ),
  PracticeQuestion(
    id: 'q12',
    tenseId: 'past_simple',
    topicId: 'work',
    situation: 'Question About Yesterday',
    prompt: 'Did you ____ the client feedback from yesterday\'s call?',
    options: ['received', 'receive', 'receiving', 'receives'],
    correctIndex: 1,
    explanation: 'After "Did" in a past question, always use the base form of the verb ("receive").',
  ),

  // Travel & Stories
  PracticeQuestion(
    id: 'q13',
    tenseId: 'present_simple',
    topicId: 'travel',
    situation: 'Train Timetable',
    prompt: 'Excuse me, what time ____ the next airport express leave?',
    options: ['is', 'do', 'does', 'did'],
    correctIndex: 2,
    explanation: 'Fixed timetables use Simple Present. "The next airport express" is singular → "does".',
  ),
  PracticeQuestion(
    id: 'q14',
    tenseId: 'past_simple',
    topicId: 'travel',
    situation: 'Last Trip',
    prompt: 'We ____ the coastal highway and stopped at three beaches last summer.',
    options: ['drive', 'drove', 'have driven', 'will drive'],
    correctIndex: 1,
    explanation: '"Last summer" is a finished past time → Simple Past ("drove").',
  ),
  PracticeQuestion(
    id: 'q15',
    tenseId: 'past_perfect',
    topicId: 'travel',
    situation: 'At the Gate',
    prompt: 'By the time we reached the platform, the train ____.',
    options: ['already left', 'has already left', 'had already left', 'leaves'],
    correctIndex: 2,
    explanation: 'The train left before they reached the platform → Past Perfect ("had already left").',
  ),
  PracticeQuestion(
    id: 'q16',
    tenseId: 'present_perfect',
    topicId: 'travel',
    situation: 'Life Experience',
    prompt: '____ you ever tried scuba diving during a holiday?',
    options: ['Did', 'Have', 'Do', 'Are'],
    correctIndex: 1,
    explanation: 'Asking about life experience with "ever" uses Present Perfect ("Have you ever tried...").',
  ),
  PracticeQuestion(
    id: 'q17',
    tenseId: 'past_perfect_continuous',
    topicId: 'travel',
    situation: 'Long Delay',
    prompt: 'We ____ for 40 minutes before the taxi finally arrived.',
    options: ['waited', 'have been waiting', 'had been waiting', 'will wait'],
    correctIndex: 2,
    explanation: 'Emphasizes duration before a past event ("arrived") → Past Perfect Continuous.',
  ),
  PracticeQuestion(
    id: 'q18',
    tenseId: 'future_continuous',
    topicId: 'travel',
    situation: 'Next Week',
    prompt: 'This time next Saturday, we ____ over the Alps!',
    options: ['fly', 'flew', 'will be flying', 'have flown'],
    correctIndex: 2,
    explanation: '"This time next Saturday" describes an ongoing future moment → Future Continuous.',
  ),

  // Everyday Conversations
  PracticeQuestion(
    id: 'q19',
    tenseId: 'future_simple',
    topicId: 'conversations',
    situation: 'Ordering Food',
    prompt: 'Everything looks delicious. I ____ the grilled paneer wrap, please.',
    options: ['have', 'will have', 'had', 'am having'],
    correctIndex: 1,
    explanation: 'When deciding on the spot at a café, use Simple Future ("I will have...").',
  ),
  PracticeQuestion(
    id: 'q20',
    tenseId: 'present_continuous',
    topicId: 'conversations',
    situation: 'Weekend Plan',
    prompt: 'We ____ Maya for coffee tonight at 6:30 PM.',
    options: ['are meeting', 'meet', 'met', 'have met'],
    correctIndex: 0,
    explanation: 'Fixed social plans in the near future commonly use Present Continuous ("are meeting").',
  ),
  PracticeQuestion(
    id: 'q21',
    tenseId: 'present_perfect',
    topicId: 'conversations',
    situation: 'Recent News',
    prompt: 'Thanks for asking, I have ____ finished lunch.',
    options: ['yesterday', 'just', 'tomorrow', 'ago'],
    correctIndex: 1,
    explanation: '"Just" pairs naturally with Present Perfect for very recent actions.',
  ),
  PracticeQuestion(
    id: 'q22',
    tenseId: 'past_continuous',
    topicId: 'conversations',
    situation: 'Missed Call',
    prompt: 'Sorry I missed your call — I ____ to my sister when you rang.',
    options: ['talk', 'was talking', 'have talked', 'am talking'],
    correctIndex: 1,
    explanation: 'Ongoing action when another event ("rang") happened → Past Continuous ("was talking").',
  ),
  PracticeQuestion(
    id: 'q23',
    tenseId: 'present_perfect_continuous',
    topicId: 'conversations',
    situation: 'Catching Up',
    prompt: 'How long ____ you been learning to play the guitar?',
    options: ['did', 'are', 'have', 'will'],
    correctIndex: 2,
    explanation: '"How long ... been + verb-ing" requires "have" (Present Perfect Continuous).',
  ),
  PracticeQuestion(
    id: 'q24',
    tenseId: 'future_perfect',
    topicId: 'conversations',
    situation: 'Setting a Goal',
    prompt: 'I hope I ____ all 12 tenses by the end of this week.',
    options: ['master', 'will have mastered', 'mastered', 'am mastering'],
    correctIndex: 1,
    explanation: '"By the end of this week" marks a deadline → Future Perfect ("will have mastered").',
  ),
];

List<PracticeQuestion> getQuestionsForTopic(String topicId) {
  if (topicId == 'mixed') {
    final copy = List<PracticeQuestion>.from(kPracticeQuestions);
    copy.shuffle();
    return copy.take(10).toList();
  }
  return kPracticeQuestions.where((q) => q.topicId == topicId).toList();
}

List<PracticeQuestion> getQuestionsForTense(String tenseId) {
  final exact = kPracticeQuestions.where((q) => q.tenseId == tenseId).toList();
  if (exact.length >= 2) return exact;
  return kPracticeQuestions.take(4).toList();
}
