#!/bin/bash

ADMIN1="Prashant.Dangi@scaler.com"
ADMIN2="Swastik.Sharma@scaler.com"
ADMIN3="vilas.varghese@scaler.com"

STUDENT_EMAILS=(
"nithyaparvathi.s@gmail.com"
"mailathariharan@gmail.com"
"smazhar98@gmail.com"
"prskrishnar@gmail.com"
"abhishek.singh1996@scaler.com"
"yolo1740@gmail.com"
"vedantmchellani@gmail.com"
"saikoppula77@gmail.com"
"sanjay.kh@zohomail.in"
"ghosh.92.shubhankar@gmail.com"
"dharanmyl@gmail.com"
"mr.varunpv@gmail.com"
"komalssingh96@gmail.com"
"patilom139@gmail.com"
"parag.sanyasi@gmail.com"
"prajjubh2@gmail.com"
"surbhisaurav9@gmail.com"
"arshad.pasha111@gmail.com"
"ranjeetkumar.be01@gmail.com"
)

for i in {1..19}
do
    PROFILE="Cybersecurity Account $i"
    STUDENT_EMAIL=${STUDENT_EMAILS[$((i-1))]}

    echo "======================================"
    echo "Profile: $PROFILE"
    echo "Student Email: $STUDENT_EMAIL"

    ACCOUNT_ID=$(aws sts get-caller-identity \
        --profile "$PROFILE" \
        --query Account \
        --output text)

    # Generate Notification JSON
    cat > notification.json <<EOF
[
  {
    "Notification": {
      "NotificationType": "ACTUAL",
      "ComparisonOperator": "GREATER_THAN",
      "Threshold": 100,
      "ThresholdType": "PERCENTAGE"
    },
    "Subscribers": [
      { "SubscriptionType": "EMAIL", "Address": "$ADMIN1" },
      { "SubscriptionType": "EMAIL", "Address": "$ADMIN2" },
      { "SubscriptionType": "EMAIL", "Address": "$ADMIN3" },
      { "SubscriptionType": "EMAIL", "Address": "$STUDENT_EMAIL" }
    ]
  }
]
EOF

    # Create Monthly Budget
    aws budgets create-budget \
        --region us-east-1 \
        --profile "$PROFILE" \
        --account-id "$ACCOUNT_ID" \
        --budget file://monthly-budget.json \
        --notifications-with-subscribers file://notification.json

    # Create Daily Budget
    aws budgets create-budget \
        --region us-east-1 \
        --profile "$PROFILE" \
        --account-id "$ACCOUNT_ID" \
        --budget file://daily-budget.json \
        --notifications-with-subscribers file://notification.json

    echo "Completed: $PROFILE"
done