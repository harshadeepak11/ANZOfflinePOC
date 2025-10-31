Hello Everyone, Welcome! I have created a poc to demonstrate the offline sync.

Lets Understand the highlevel code implementation here.

**App Launch -> HomeView() -> onLoad** calls the loadBooks from the HomeViewModel()

<img width="734" height="531" alt="Screenshot 2025-10-31 at 1 15 37 PM" src="https://github.com/user-attachments/assets/ff1b88dc-f41b-4418-bda4-a065e696b565" />

.onAppear {
            viewModel.loadBooks()
        }

The above code make a call to the HomeViewModel()

HomeViewmodel Basically Initializes the Repository as a param and has below functions

**func loadBooks()** -> Laods from the Cache
**func syncBooks() async**  -> Hits the API and syncs if network is available.
<img width="637" height="329" alt="Screenshot 2025-10-31 at 1 13 30 PM" src="https://github.com/user-attachments/assets/ad60233e-af70-4aeb-82dc-8aa9dd205595" />


**Storage:** 

We have Local and remote sources.
Local uses the Core Data and remote fetches the data from API.
**Classes are shown in below image:**

<img width="241" height="177" alt="Screenshot 2025-10-31 at 1 09 31 PM" src="https://github.com/user-attachments/assets/57b49985-c150-4887-ac58-c03f70151c24" />

**We have Utilities to Create Image, Cache and Sync Image. The below are the associated classes for it**.

<img width="242" height="145" alt="Screenshot 2025-10-31 at 1 12 54 PM" src="https://github.com/user-attachments/assets/0ff94953-34da-4001-a861-e42267bf7137" />

**The Final HomeScreen looks like the below:**

<img width="350" height="800" alt="Simulator Screenshot - iPhone 16 Pro - 2025-10-31 at 13 15 59" src="https://github.com/user-attachments/assets/82f694c9-7fe0-4477-a777-92dc1824c23a" />


**With this Code we have the Testing for Unit and UI has been covered.**
