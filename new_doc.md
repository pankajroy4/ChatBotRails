WhatsApp Chatbot Integration with Meta Developer
=================================================
Overview:
  This document provides a detailed step-by-step guide for integrating a WhatsApp chatbot using the Meta for Developers platform.

1.Prerequisites
    You must have an active Facebook account.
    Log in to Facebook in your browser before performing any of the steps below.
    All subsequent operations require you to remain logged in to your Facebook account in the same browser.

2.Register as a Meta Developer
    While logged into Facebook, visit the following registration link:
    Meta Developer Registration: https://developers.facebook.com/async/registration/dialog/?src=default

    Enter your mobile number, and verify it using the OTP sent to your device.
    Enter your email address (this must be associated with your Facebook account) and verify it using OTP.
    Select the appropriate “Who you are” option.
    Complete the registration process.
    Once complete, you’ll be redirected to the Create App page. You may proceed or exit.

3.Create a Meta Business Portfolio
    Go to Meta Business Suite: https://business.facebook.com/
    Verify your email if prompted, to gain full access.
    This portfolio will act as your Meta Business Account — a container to manage:
      Users and system users
      Connected apps
      Assets such as WhatsApp accounts and catalogs

    Note:
      A single Business Portfolio can contain multiple apps.
      One app can be linked to multiple WABA of same business portfolio. In our business portfolio, we will have 100s of WABA. All these WABA belongs to business portfolio and can we connetced to single app (ChatBot). This is useful for multi-tenant applications.

4.Create Your App
    You can create the app either via the Developer Portal or Business Suite.

    Option 1: Developer Portal
    Visit: https://developers.facebook.com/apps/

    Option 2 (Recommended): Business Suite
    Go to https://business.facebook.com/

    Click on the Settings icon in the left sidebar.
    Under Accounts, select Apps.
    Click Create New App ID.
    Enter your app details:
      Use Case: Select “Other”
      App Type: Choose “Business”

    Verify the app details and click Create App.
    Enter your Facebook password when prompted.
    Once created, you will be redirected to your App Dashboard.

    Example URL:
    https://developers.facebook.com/apps/your_app_id_here/add/?business_id=your_business_id_here


    Example:
    https://developers.facebook.com/apps/1155817293128891/add/?business_id=1126867646301358

5.Add Products to Your App (WhatsApp)
  Step 1: Add the WhatsApp product

    On your App Dashboard, scroll to the “Add Products to Your App” section.
    Under WhatsApp, click Set Up.
    Select your Business Portfolio and click Next.
    You’ll be redirected to the WhatsApp Business Quickstart page, e.g.:

    https://developers.facebook.com/apps/<app_id>/whatsapp-business/wa-dev-quickstart/?business_id=<business_id>

  Step 2: Generate an webhook verification token

    Click Start Using API.
    Select the Test WhatsApp Business Account.
    Click Generate Token and copy the token for future use.

    This token is temporary. You can regenerate it anytime from:
    Developers Portal → Your App → WhatsApp → API Setup

  Step 3: Verify Connection

    You’ll be assigned a test phone number automatically.
    Add a recipient phone number under Manage Phone Number List.
    Enter the OTP sent to that recipient’s mobile number.
    Click Send Message to send a test “Hello World” message via WhatsApp.

    Later, you can replace this with your actual business number.

6.Configure and verifying Webhook Callback
    Important Note:
      Before proceeding, ensure that you have created a Tenant record in your database.
      This record must contain the credentials necessary for webhook verification.

      For the webhook verification step to succeed, your database must already have a Tenant record with the following attributes:

        name (required)	-	Tenant / Business Name
        phone_number_id	(required) - 	WhatsApp Phone Number ID
        access_token (required) - 	System user Access Token
        webhook_verify_token (required) -	Webhook Verification Token
        app_secret (required)	- App Secret
        waba_id	(optional) -	WhatsApp Business Account ID

      To learn how to retrieve these credentials, see the section “How to Retrieve Credentials” below.


    Now, moving further, Ensure you have a valid verification verification Token.
    Visit https://developers.facebook.com/apps/

    Select your app → In the left sidebar, under WhatsApp, click Configuration.
    Enter your Webhook endpoint URL and verify it.
    You’ll receive a GET request from Meta at your endpoint for verification.

    Development Tip:
    Use ngrok for local webhook testing and verification.

    After verification:
    Subscribe to required Webhook fields (e.g., messages, templates).
    Add the real phone number in production webhook configuration.

7.Adding New Phone Numbers

    Visit WhatsApp Manager
    Under the Account tab, view and manage phone numbers.
    Click Add New Number to add additional WhatsApp numbers.

8.Managing People and System Users 
    visit https://business.facebook.com/
    Navigate to Settings → Users.
      People: Manage individuals with access.
      System Users: Manage automated or API-based integrations.Here we can generate access token.
    To assign assets or permissions:
      Click on a user → Three-dot menu → Assign Assets.

============================ How to retrieve credentials ===============================

1.Retrieve App Secret

  Visit https://developers.facebook.com/apps/

  Select your app.
  In the left sidebar, go to Settings → Basic.
  Click Show next to App Secret (you’ll need to enter your Facebook password).

2.Retrieve App ID

  Go to https://developers.facebook.com/apps/
  You’ll find the App ID listed below each app name.

3.Retrieve Business Portfolio ID

  Visit https://business.facebook.com/

  In the left sidebar, go to Settings → Business Info.
  Your Business ID will be displayed there.

4.Retrieve WhatsApp Business Account (WABA) ID

  Go to https://business.facebook.com/

  In Settings → Accounts → WhatsApp Accounts, select your account.
  Copy the WhatsApp Business Account ID shown below.
  You can also create/link new WhatsApp accounts here.

5.Retrieve Phone Number ID
  Visit:

  https://developers.facebook.com/apps/<your_app_id>/whatsapp-business/wa-dev-console/?business_id=<your_business_id>

  You’ll see the Phone Number ID listed for each number.
  Each WhatsApp number has its own unique Phone Number ID.

6.Access WhatsApp Manager

  Visit:
  https://business.facebook.com/latest/whatsapp_manager/

7.Retrieve access token:
  visit https://business.facebook.com/
    Navigate to Settings → Users.
      People: Manage individuals with access.
      System Users: Manage automated or API-based integrations.Here we can generate access token.
    To assign assets or permissions:
      Click on a user → Three-dot menu → Assign Assets.

8.Template Management:

  Visit WhatsApp Manager → Manage Templates
  Click Manage Template to create new message templates.
  Templates typically take up to 24 hours for approval.
  You can also create Catalog Templates — ensure you have at least one product added.

  Catalog Management:

    Go to Facebook Commerce
    → Add Products.

    Select Catalog Type, Business Portfolio, and Catalog Name.
    Choose Manual Upload and add at least one product.

    Manage catalog details and assets via Commerce Manager Settings:
    https://www.facebook.com/commerce

Note:
  We store all the credentials in databse. We stored this securely by encrypting.

  Rails 8 automatically:
    Encrypts attributes( whcih we declare in model as: "encrypts :attr_name") before saving to the database
    Decrypts them when you read them back
    Handles signing, key management, and rotations internally

  Rails uses three keys for Active Record encryption:

    ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY	- Main encryption/decryption key
    ACTIVE_RECORD_ENCRYPTION_DETERMINISTIC_KEY - 	Used for deterministic encryption (for searchable fields)
    ACTIVE_RECORD_ENCRYPTION_KEY_DERIVATION_SALT -	Used to derive unique sub-keys securely

    We must define them in environment variables (or Rails credentials).

  Run this command:

    bin/rails db:encryption:init

    Rails will generate something like: (Add this to your credentials or environment)

      active_record_encryption:
        primary_key: fD8x6ZO...........JzOBmg
        deterministic_key: pYFzJZ.............mTR2bAz2gq
        key_derivation_salt: Qf29pwF.............uaqHz4lQ
