Diet Plan Feature:
- reset/stop plan does not stop the plan. when a user tries to get the diet action for that plan that was previously stopped, the status stills shows that it is on going.
- Can the endpoint to get active plan add a field to know how many days has passed since the plan started.
- What is the correct api for getting diet plans by category. i am getting this error: "Can’t find /api/diet/search-diet-by-category?id=686becef69e41502bedfb898&page=1&limit=6 with GET method on this server"

-------------
- INCONSISTENT RESPONSE: the category value from each of the diet plans returned from this endpoint ("/api/diet/get-completed-diet-plans) doesnt align with the correct format which is {'_id': "title", }, please treat as URGENT


Workout Plan Feature:
- category in the response should include a user friendly name not just in ID form. for example {category: 60f8c0f4e3a2f72b94a10c4d}
[x] no endpoint to search workout plans by name
- no endpoint to get workout by category
- add total number of users to each workout plan
- add something to each workout exercise to indicate what type it is (set based or time based)
- add a youtube link value to each workout exercise
- add an image to each exercise
- i am unable to join a workout plan. "/workoutplan/join-workoutplan"



Analysis Feature:
- endpoint to get water logs is failing.
- create endpoint to get weight improvement tips
- create endpoint to get weight loss data
- create endpoint to get the total number of completed diet plans
- create endpoint to get the total number of completed workout plans 