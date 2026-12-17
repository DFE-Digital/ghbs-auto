Feature: GHBS - Util - Data management
  Background:
    Given we open and login to the test signin orgs management area

  @add_users_to_test_orgs_1
  Scenario Outline: Test User Management Util 01 - Add users to all orgs
    Given we select org <Org> to add a user too
    When we add first name "XXXX" last name "XXXX" email "XXX.XXXXX@education.gov.uk" to associate with the org
    And we set their permission level to "End User"
    Then we see the confirmation message showing the user has been added to the org
    Examples:
      | Org                                      |
      # ABBEY ACADEMIES TRUST (Open) Multi-academy trust - Note: has 0 academies
      | UID: 2044, UKPRN: 10058308, UPIN: 135399 |
      # ABBEY MULTI ACADEMY TRUST (Open) Multi-academy trust
      | UID: 2046, UKPRN: 10059141, UPIN: 135666 |
      # ALCESTER GRAMMAR SCHOOL (Open) Single-academy trust
      | UID: 2092, UKPRN: 10058464, UPIN: 135740 |
      # Alcester Grammar School (Open) Academy converter - part of ALCESTER GRAMMAR SCHOOL
      | URN: 136622, UKPRN: 10033336, UPIN: 119579 |
      # Arnfield Independent School (Open) - Other independent special school
      | URN: 135187, UKPRN: 10022931 |
      # Bede Academy (Open) Academy sponsor led - Part of EMMANUEL SCHOOLS FOUNDATION
      | URN: 135619, UKPRN: 10027529, UPIN: 118883 |
      # Beulah Junior School (Open) Community school
      | URN: 101712, UKPRN: 10075055 |
      # Brookland Infant and Nursery School (Open) Community school
      | URN: 101263, UKPRN: 10071950 |
      # Bourne Abbey Church of England Primary Academy (Open) Academy converter - Part of INFINITY ACADEMIES TRUST
      | URN: 136354, UKPRN: 10032221, UPIN: 119379 |
      # CAMDEN LONDON BOROUGH COUNCIL (Open) Is a council
      | UKPRN: 10003988, UPIN: 111617 |
      # Colsterworth Church of England Primary School (Open) Academy sponsor led  - Part of INFINITY ACADEMIES TRUST
      | URN: 146279, UKPRN: 10080980, UPIN: 141133 |
      # E-ACT (Open) Multi-academy trust
      | UID: 2974, UKPRN: 10058234, UPIN: 135155 |
      # E-ACT Heartlands Academy (Open) Academy sponsor led - Part of E-ACT
      | URN: 135907, UKPRN: 10028140, UPIN: 119140 |
      # Goldington Green Academy (Open) Academy converter - Part of HEART ACADEMIES TRUST
      | URN: 139523, UKPRN: 10040822, UPIN: 123268 |
      # GOLDINGTON GREEN ACADEMY (Open) Single-academy trust (has 0 schools and is not related to Goldington Green Academy URN: 139523
      | UID: 3198, UKPRN: 10060358, UPIN: 137652 |
      # Green Lane Community Special School (Open) Community special school
      | URN: 111495, UKPRN: 10015416, UPIN: 125416 |
      # HAZELWICK SCHOOL (Open) Single-academy trust
      | UID: 3361, UKPRN: 10058957, UPIN: 135335 |
      # Hazelwick School (Open) Academy converter - Part of HAZELWICK SCHOOL
      | URN: 137263, UKPRN: 10034642, UPIN: 120263 |
      # Hamilton School (Open) Foundation special school
      | URN: 103600, UKPRN: 10071153 |
      # Heath Lane Nursery School (Open) Local authority nursery school - Part of Roots Federation
      | URN: 117070 |
      # INSPIRE Free Special School (Open) Free schools special - Part of RIVERMEAD INCLUSIVE TRUST
      | URN: 141005, UKPRN: 10047199, UPIN: 130514 |
      # Leeds Jewish Free School (Open) Free schools - Part of THE LEEDS JEWISH FREE SCHOOL
      | URN: 139773, UKPRN: 10042063, UPIN: 123321 |
      # Lightcliffe Academy (Open) Academy sponsor led - Part of ABBEY MULTI ACADEMY TRUST
      | URN: 137036, UKPRN: 10034739, UPIN: 120036 |
      # Manor Park Primary School (Open) Community school
      | URN: 103691, UKPRN: 10068848 |
      # Muriel Green Nursery School (Open) Local authority nursery school - Part of Roots Federation
      | URN: 133975 |
      # Newborough CofE Primary School (Open) Academy sponsor led - Part of PETERBOROUGH DIOCESE EDUCATION TRUST
      | URN: 151296, UKPRN: 10096332, UPIN: 165704 |
      # New River College Secondary (Open) Pupil referral unit
      | URN: 100391, UKPRN: 10016941, UPIN: 126941 |
      # Oakridge Junior School (Open) Community school - Part of Oakridge Schools Federation
      | URN: 115974, UKPRN: 10070608 |
      # Park Spring Primary School (Open) Community school
      | URN: 107964, UKPRN: 10072251 |
      # PETERBOROUGH DIOCESE EDUCATION TRUST (Open) Multi-academy trust
      | UID: 4192, UKPRN: 10060427, UPIN: 137857 |
      # Solihull Alternative Provision Academy (Open) Free schools alternative provision - Part of SOLIHULL ALTERNATIVE PROVISION MULTI ACADEMY TRUST
      | URN: 143918, UKPRN: 10067415 |
      # THE AYLESBURY VALE ACADEMY (Open) Single-academy trust
      | UID: 2218, UKPRN: 10058250, UPIN: 135211 |

  @add_users_to_test_orgs_2
  Scenario Outline: Test User Management Util 02 - Add users to cut down list all orgs
    Given we select org <Org> to add a user too
    When we add first name "XXX" last name "XXXX" email "XXXX@education.gov.uk" to associate with the org
    And we set their permission level to "End User"
    Then we see the confirmation message showing the user has been added to the org
    Examples:
      | Org                                      |
      # MAT - ABBEY ACADEMIES TRUST (Open)  Multi-academy trust
      | UID: 2044, UKPRN: 10058308, UPIN: 135399 |
      # SAT - ALCESTER GRAMMAR SCHOOL (Open)  Single-academy trust
      | UID: 2092, UKPRN: 10058464, UPIN: 135740 |
      # Single School - Colsterworth Church of England Primary School (Open)  Academy sponsor led  - Part of ABBEY ACADEMIES TRUST
      | URN: 146279, UKPRN: 10080980, UPIN: 141133 |
      # Single School - Heath Lane Nursery School (Open) Local authority nursery school - Part of Roots Federation
      | URN: 117070 |
      # Single School - Manor Park Primary School (Open) Community school
      | URN: 103691, UKPRN: 10068848 |
      # Single School - Muriel Green Nursery School (Open) Local authority nursery school
      | URN: 133975 |
      # MAT - PETERBOROUGH DIOCESE EDUCATION TRUST (Open)  Multi-academy trust
      | UID: 4192, UKPRN: 10060427, UPIN: 137857 |
      # SAT - THE AYLESBURY VALE ACADEMY (Open)  Single-academy trust
      | UID: 2218, UKPRN: 10058250, UPIN: 135211 |