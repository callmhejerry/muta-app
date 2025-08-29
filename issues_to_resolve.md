Diet Plan Feature:
- reset/stop plan does not stop the plan. when a user tries to get the diet action for that plan that was previously stopped, the status stills shows that it is on going.
- Can the endpoint to get active plan add a field to know how many days has passed since the plan started.
- What is the correct api for getting diet plans by category. i am getting this error: "Can’t find /api/diet/search-diet-by-category?id=686becef69e41502bedfb898&page=1&limit=6 with GET method on this server"


Workout Plan Feature:
- No endpoint to get Workout categories
- /api/workoutplan/active-workoutplans : this endpoint is returning status code - 400. if there is no active workout plans please return an empty array, rather than throwing an error.
