Diet Plan Feature:
- reset/stop plan does not stop the plan. when a user tries to get the diet action for that plan that was previously stopped, the status stills shows that it is on going.
- Can the endpoint to get active plan add a field to know how many days has passed since the plan started.

-------------
- INCONSISTENT RESPONSE: the category value from each of the diet plans returned from this endpoint ("/api/diet/get-completed-diet-plans) doesnt align with the correct format which is {'_id': "title", }, please treat as URGENT


Workout Plan Feature:
- add total number of users to each workout plan
- add a youtube link value to each workout exercise
- add an image to each exercise
- After joining a workout plan , and i try to get the workout plan action , i get this error "Workout plan action not found"


Analysis Feature:
- create endpoint to get weight improvement tips
- create endpoint to get weight loss data
- create endpoint to get the total number of completed diet plans (in number)
- create endpoint to get the total number of completed workout plans (in number)