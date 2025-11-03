1.You must have a facebook account.
  Login with facebook in the browser.

For all below operation, you must first loggedin with the facebook in the browser.

2.While keeping logged-in with Facenook, Register as a Meta Developer
  https://developers.facebook.com/async/registration/dialog/?src=default
  Enter mobile number, veirfy it by entering OTP.
  Enter email address, veirfy it by entering OTP. NOTE: This email must be already associated with you facebook account.
  Choose who you are.
  Complete the registration.(This will automatically redirect to create app page. You may proceed or exit. )

3.After this: visit the link: https://business.facebook.com/
  Verify email to get full access(If not verified)
  This will be our meta bussiness portfolio. Under setting,you cand manage user, system useres and other assets.
  One Business portfolio can have mutiple app connected. This is helpful in multi-tanent app which is our requirements.

4.Visit this link to create your app (PurepaniChatBot/ SimpleDairyChatBot)
  https://developers.facebook.com/apps/

  Alternatively(receomended approach), visit https://business.facebook.com/ to create app
  Go to settings(Gear icon on left bottom sidebar). Then click apps under accounts.
  A popup will be appear, click "create new app id" , follow the process to create the app.

  App creation:
  --------------
  Enter app details.
  In Use case , choose "Other"
  In Type, Choose "Business"
  Verify app details, and create the app. You will be prompt to enter FB password.
  After app creation, you will be redirect to you app Dashboard.
  This is the place where we manage all usecases for our app.

  App Dashboard URL:
  https://developers.facebook.com/apps/your_app_id_here/add/?business_id=your_business_id_here
  
  For example:
  https://developers.facebook.com/apps/1155817293128891/add/?business_id=1126867646301358

Now we have to add the products to our app: (It will be the use case)
Initialy, we will add  whatsapp to our app. On adding whatsapp, callback will be automatically added, we just have to configure the callback.

5.Creating and linking  Whatssapp Account  to business portfolio:

On App Dashboard page, In the section "Add products to your app", click on "setup" Under whatsapp card.

select the businnes portfolio and read the details, now click next.
You will be redirected to
https://developers.facebook.com/apps/1155817293128891/whatsapp-business/wa-dev-quickstart/?business_id=1126867646301358

click on "Start Using API"
Generate the Access Token.
While generating access token select the Test Whatapp business account.
copy the access token for future use: 
  EAAQbNa8upLsBPjFWyYPtFoM0J8yF6628wyeNZBbKxjGGGQzZBlGRsyV9AUJHczRfrBrQyR7fLHlZCCA4LjUptBZABfTjiMvRxPCC03jYJqwg3rIjG5nrI3Ww13PxrUtr3a8oy3hXY9247JKpWKpzSih8Iu88Ts8mB0QWWKnxsdzkEQcXcITQrmssWIrnnPRqrPrymvj8DHz9Hd2HnVZCt0UgDZBYoiR4ZBFDAieWUqrfAZBWKgZDZD

    This will be temporary token.
    To get new token you can visit here any time.
    https://developers.facebook.com/apps/
    Click on app, In left side bar, under whatapp click "API setup" , now you can generate the new token.


You will be assigned a test number automatically. Use this number for development purpose, from this number we will be sending all the messages.

Enter/ Add the number on which you want to send a test message.(Manage Phone Number List)
Enter the OTP sended on recepient mobile number. 

Now click on send message, you will receive "Hello World" whatsapp message on the receipent number.

So we have connected the test whatapp with our app. (Later you can come here and setup the actual whatsapp business number)

6. Configuing webhook callback.
  You must have a valid token, if not get it as mentioned above.
    https://developers.facebook.com/apps/
    Click on app, In left side bar, under whatapp click "configuration".
    Enter you server end-point and verify it, you will receive a get request at you server end-point.
   Read this doc, how to respond to this callback: https://developers.facebook.com/docs/whatsapp/cloud-api/guides/set-up-webhooks

   We already have this setup.
   Use ngrock for webhook verification in develoment.

   NOTE: After verifying the webook, we must have to subscribe the specific webooks fields to send the message and templetes list at webhook verification page.

NOTE:
In the webhook configuration , we can add the real phone number to use in production.

7. Getting app Secret.
  https://developers.facebook.com/apps/
  Click on app.
  under app setting in left side bar, click on "Basic"
  You can see the "App Secret" by clcik show . You may need to enter your facebook password.

8. getting the App ID (This is you app , example MyChatBotApp)
  https://developers.facebook.com/apps/
  you can see the App id mentioned below the App listed there.


9. Getting business portfolio id( This is your business id)
  visit https://business.facebook.com/
  Click on setting on left side bar, now you can click on "Bussiness Info" , you can see the Business ID.

10. WhatsApp Business account ID
  visit : https://business.facebook.com/
  Under setting(in left side bar), Under accounts , click on whatapp account.
  You can copy the id mentioned below the whatapp account.
  By clicking "Add" you cn create/link a new whatsaap account here. So we can have multiple whatapp account within one business portfolio.


11. Getting the Phone number ID:
https://developers.facebook.com/apps/your_app_id/whatsapp-business/wa-dev-console/?business_id=your_business_id

You can see the phone_number_id
phone_number_id will be different for different phone number. You can get phone_number_id for different number by changing it from drop down.


12. To access Whatsapp manager:
 Visit https://business.facebook.com/latest/whatsapp_manager/

13. Template management.
Vist whatapp manager:  https://business.facebook.com/latest/whatsapp_manager/
Click on "Manage Template" to create all types of template. We need to connect the template to the WABA and APP.
Templete takes 24 hour to get approved.
We can also create Catalog Template from here. We must have to add atleast one product to the catlog.
NOTE: We have already done API setup(UI-based) to create catalog, link catalog and adding product to catlog.



catalog management:
We can manage catalog in commerce API.
https://www.facebook.com/commerce

In the get started, click add products.
slecte catalog type, business portfolio and catalog name

connect the catalog to your app
For upload product - Choose manual uplaod
Add atleat one product

Now  you can visit the commerce manager and manage the catlog.
For assests, permision, delete etc for catalog, goto settings of commerce manager:  https://www.facebook.com/commerce


To add new phone numners:
visit: https://business.facebook.com/latest/whatsapp_manager/
Under account tab, you can see the phone numbers, click to add new phone numbers


People and sytem User
=======================
visit https://business.facebook.com/
goto settings > users
here we ahve people and system user.
We can manage both here. We an assign assets and permissions etc to people and system user.

click on people. click on three dot to assign assets.








