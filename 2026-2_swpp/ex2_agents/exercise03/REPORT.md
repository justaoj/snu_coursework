## Exercise 3

I would use five tools. The fifth would be `get_course_information()` with no
arguments, returning the course number, instructor, meeting time, room, and TA
contact. Course-information questions do not naturally provide a reliable keyword,
so a no-argument tool avoids a model guessing one. The four existing tools still
cover grading, policy, week-specific schedule questions, and the fallback search;
the fallback remains necessary for questions that do not fit a specific tool.
