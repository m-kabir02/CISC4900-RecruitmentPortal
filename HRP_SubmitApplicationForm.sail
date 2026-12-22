a!localVariables(
  local!isSubmitting: false,
  local!confirmEmail: a!defaultValue(
    ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{8a382ad8-abab-48fc-aa1e-597c1b9505a4}email'],
    ""
  ),
  local!applicantResumeDoc: if(
    a!isNullOrEmpty(
      ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{3a65946f-e5be-4ee4-8660-7513b2e9a1dd}resumeid']
    ),
    null,
    todocument(
      ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{3a65946f-e5be-4ee4-8660-7513b2e9a1dd}resumeid']
    )
  ),
  local!applicantCoverLetterDoc: if(
    a!isNullOrEmpty(
      ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{9e318cb4-b639-4c6d-85ee-fbe26716e463}coverletterid']
    ),
    null,
    todocument(
      ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{9e318cb4-b639-4c6d-85ee-fbe26716e463}coverletterid']
    )
  ),
  a!headerContentLayout(
    header: a!cardLayout(
      contents: {
        a!columnsLayout(
          columns: {
            a!columnLayout(
              contents: {
                a!richTextDisplayField(
                  value: {
                    a!richTextItem(
                      text: "NYC Internship Opportunities Portal",
                      size: "LARGE",
                      style: "STRONG"
                    ),
                    char(10),
                    a!richTextItem(
                      text: "Explore active positions and submit your application.",
                      color: "SECONDARY",
                      style: "EMPHASIS"
                    )
                  }
                )
              }
            ),
            a!columnLayout(
              contents: {
                a!buttonLayout(
                  primaryButtons: {
                    a!buttonWidget(
                      label: "← BACK TO POSITIONS",
                      style: "OUTLINE",
                      validate: false,
                      saveInto: ri!onCancel
                    )
                  }
                )
              },
              width: "NARROW"
            )
          }
        )
      },
      style: "ACCENT",
      shape: "SQUARED",
      marginBelow: "STANDARD"
    ),
    contents: {
      a!columnsLayout(
        stackWhen: { "PHONE", "TABLET_PORTRAIT" },
        columns: {
          /* Fluid Left Spacer (auto-balances on ultrawide monitors) */
          a!columnLayout(contents: {}),
          /* Centered Application Form */
          a!columnLayout(
            width: "WIDE_PLUS",
            contents: {
              a!boxLayout(
                label: "Applying for position: " & a!defaultValue(
                  index(
                    ri!selectedPosition,
                    'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle',
                    null
                  ),
                  "Internship Position"
                ) & if(
                  a!isNullOrEmpty(
                    index(
                      ri!selectedPosition,
                      'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit',
                      null
                    )
                  ),
                  "",
                  " - " & index(
                    ri!selectedPosition,
                    'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit',
                    ""
                  )
                ),
                style: "INFO",
                contents: {
                  /* Section 1: Personal Information */
                  a!sectionLayout(
                    label: "Personal Information",
                    contents: {
                      a!columnsLayout(
                        columns: {
                          a!columnLayout(
                            contents: {
                              a!textField(
                                label: "First Name",
                                value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{6a008252-cbe1-43d2-bd98-52382457c5d3}firstname'],
                                saveInto: {
                                  a!save(
                                    ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{6a008252-cbe1-43d2-bd98-52382457c5d3}firstname'],
                                    trim(save!value)
                                  ),
                                  a!save(
                                    ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{982a52bb-60c8-49fa-aab0-0823b7fc4ada}firstname'],
                                    trim(save!value)
                                  )
                                },
                                required: true,
                                validations: if(
                                  and(
                                    not(
                                      a!isNullOrEmpty(
                                        ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{6a008252-cbe1-43d2-bd98-52382457c5d3}firstname']
                                      )
                                    ),
                                    len(
                                      stripwith(
                                        lower(
                                          ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{6a008252-cbe1-43d2-bd98-52382457c5d3}firstname']
                                        ),
                                        "abcdefghijklmnopqrstuvwxyz '-"
                                      )
                                    ) > 0
                                  ),
                                  "Please enter a valid first name using letters, hyphens, or apostrophes.",
                                  null
                                )
                              )
                            }
                          ),
                          a!columnLayout(
                            contents: {
                              a!textField(
                                label: "Last Name",
                                value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{d6497982-1e24-4f8f-9c58-a9eaeef342df}lastname'],
                                saveInto: {
                                  a!save(
                                    ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{d6497982-1e24-4f8f-9c58-a9eaeef342df}lastname'],
                                    trim(save!value)
                                  ),
                                  a!save(
                                    ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{17478f83-b149-4bbb-970e-02c8c6047dbd}lastname'],
                                    trim(save!value)
                                  )
                                },
                                required: true,
                                validations: if(
                                  and(
                                    not(
                                      a!isNullOrEmpty(
                                        ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{d6497982-1e24-4f8f-9c58-a9eaeef342df}lastname']
                                      )
                                    ),
                                    len(
                                      stripwith(
                                        lower(
                                          ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{d6497982-1e24-4f8f-9c58-a9eaeef342df}lastname']
                                        ),
                                        "abcdefghijklmnopqrstuvwxyz '-"
                                      )
                                    ) > 0
                                  ),
                                  "Please enter a valid last name using letters, hyphens, or apostrophes.",
                                  null
                                )
                              )
                            }
                          )
                        }
                      )
                    }
                  ),
                  /* Section 2: Contact Information */
                  a!sectionLayout(
                    label: "Contact Information",
                    contents: {
                      a!columnsLayout(
                        columns: {
                          a!columnLayout(
                            contents: {
                              a!textField(
                                label: "Email",
                                value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{8a382ad8-abab-48fc-aa1e-597c1b9505a4}email'],
                                saveInto: a!save(
                                  ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{8a382ad8-abab-48fc-aa1e-597c1b9505a4}email'],
                                  lower(trim(save!value))
                                ),
                                required: true,
                                validations: a!localVariables(
                                  local!email: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{8a382ad8-abab-48fc-aa1e-597c1b9505a4}email'],
                                  local!atPos: if(
                                    a!isNullOrEmpty(local!email),
                                    0,
                                    find("@", local!email)
                                  ),
                                  local!dotPos: if(
                                    local!atPos > 0,
                                    find(".", local!email, local!atPos),
                                    0
                                  ),
                                  if(
                                    or(
                                      a!isNullOrEmpty(local!email),
                                      and(
                                        local!atPos > 1,
                                        local!dotPos > local!atPos + 1,
                                        right(local!email, 1) <> ".",
                                        not(like(local!email, "* *"))
                                      )
                                    ),
                                    null,
                                    "Please enter a valid email address."
                                  )
                                )
                              )
                            }
                          ),
                          a!columnLayout(
                            contents: {
                              a!textField(
                                label: "Confirm Email",
                                value: local!confirmEmail,
                                saveInto: a!save(
                                  local!confirmEmail,
                                  lower(trim(save!value))
                                ),
                                required: true,
                                validations: if(
                                  or(
                                    a!isNullOrEmpty(local!confirmEmail),
                                    ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{8a382ad8-abab-48fc-aa1e-597c1b9505a4}email'] = local!confirmEmail
                                  ),
                                  null,
                                  "Email addresses do not match."
                                )
                              )
                            }
                          ),
                          a!columnLayout(
                            contents: {
                              a!textField(
                                label: "Phone Number",
                                value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber'],
                                saveInto: {
                                  a!save(
                                    ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber'],
                                    trim(save!value)
                                  ),
                                  a!save(
                                    ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber'],
                                    if(
                                      len(
                                        cleanwith(
                                          ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber'],
                                          "0123456789"
                                        )
                                      ) = 10,
                                      left(
                                        cleanwith(
                                          ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber'],
                                          "0123456789"
                                        ),
                                        3
                                      ) & "-" & mid(
                                        cleanwith(
                                          ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber'],
                                          "0123456789"
                                        ),
                                        4,
                                        3
                                      ) & "-" & right(
                                        cleanwith(
                                          ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber'],
                                          "0123456789"
                                        ),
                                        4
                                      ),
                                      ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber']
                                    )
                                  )
                                },
                                placeholder: "000-000-0000",
                                required: true,
                                validations: if(
                                  and(
                                    not(
                                      a!isNullOrEmpty(
                                        ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber']
                                      )
                                    ),
                                    len(
                                      cleanwith(
                                        tostring(
                                          ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber']
                                        ),
                                        "0123456789"
                                      )
                                    ) <> 10
                                  ),
                                  "Please enter a valid 10-digit phone number (e.g., 212-555-0199).",
                                  null
                                )
                              )
                            }
                          )
                        }
                      )
                    }
                  ),
                  /* Section 3: Education Information */
                  a!sectionLayout(
                    label: "Education Information",
                    contents: {
                      a!columnsLayout(
                        columns: {
                          a!columnLayout(
                            contents: {
                              a!textField(
                                label: "University / College",
                                value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{04da25d4-110e-49dc-9fba-7aed8c8807b2}university'],
                                saveInto: a!save(
                                  ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{04da25d4-110e-49dc-9fba-7aed8c8807b2}university'],
                                  trim(save!value)
                                ),
                                required: true,
                                validations: if(
                                  and(
                                    not(
                                      a!isNullOrEmpty(
                                        ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{04da25d4-110e-49dc-9fba-7aed8c8807b2}university']
                                      )
                                    ),
                                    len(
                                      ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{04da25d4-110e-49dc-9fba-7aed8c8807b2}university']
                                    ) < 2
                                  ),
                                  "Please enter the full name of your college or university.",
                                  null
                                )
                              ),
                              a!dropdownField(
                                label: "Degree Level",
                                placeholder: "Choose Degree Level",
                                choiceLabels: { "Undergraduate", "Graduate", "PhD" },
                                choiceValues: { "Undergraduate", "Graduate", "PhD" },
                                value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{e7963cda-079f-4607-89f9-d286c52cbc32}degreelevel'],
                                saveInto: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{e7963cda-079f-4607-89f9-d286c52cbc32}degreelevel'],
                                required: true
                              ),
                              a!dropdownField(
                                label: "Year in Program",
                                placeholder: "Choose Year in Program",
                                choiceLabels: {
                                  "Freshman",
                                  "Sophomore",
                                  "Junior",
                                  "Senior",
                                  "Master Year 1",
                                  "Master Year 2"
                                },
                                choiceValues: {
                                  "Freshman",
                                  "Sophomore",
                                  "Junior",
                                  "Senior",
                                  "Master Year 1",
                                  "Master Year 2"
                                },
                                value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{665787e2-4ea9-46f8-ae20-08d54c21fa5a}yearinprogram'],
                                saveInto: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{665787e2-4ea9-46f8-ae20-08d54c21fa5a}yearinprogram'],
                                required: true
                              )
                            }
                          ),
                          a!columnLayout(
                            contents: {
                              a!textField(
                                label: "Major",
                                value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{961b97db-a886-42d7-bd78-b56d54aced54}major'],
                                saveInto: a!save(
                                  ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{961b97db-a886-42d7-bd78-b56d54aced54}major'],
                                  trim(save!value)
                                ),
                                required: true,
                                validations: if(
                                  and(
                                    not(
                                      a!isNullOrEmpty(
                                        ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{961b97db-a886-42d7-bd78-b56d54aced54}major']
                                      )
                                    ),
                                    len(
                                      stripwith(
                                        lower(
                                          ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{961b97db-a886-42d7-bd78-b56d54aced54}major']
                                        ),
                                        "abcdefghijklmnopqrstuvwxyz &/-"
                                      )
                                    ) > 0
                                  ),
                                  "Please enter a valid academic major.",
                                  null
                                )
                              ),
                              a!dateField(
                                label: "Graduation Date (or Expected)",
                                value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{1c02c69e-ff35-4f0e-b49b-e9b7799b0410}graduationdate'],
                                saveInto: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{1c02c69e-ff35-4f0e-b49b-e9b7799b0410}graduationdate'],
                                required: true,
                                validations: if(
                                  and(
                                    not(
                                      a!isNullOrEmpty(
                                        ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{1c02c69e-ff35-4f0e-b49b-e9b7799b0410}graduationdate']
                                      )
                                    ),
                                    or(
                                      ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{1c02c69e-ff35-4f0e-b49b-e9b7799b0410}graduationdate'] < date(1970, 1, 1),
                                      ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{1c02c69e-ff35-4f0e-b49b-e9b7799b0410}graduationdate'] > date(2035, 12, 31)
                                    )
                                  ),
                                  "Please enter a graduation date between 01/01/1970 and 12/31/2035.",
                                  null
                                )
                              )
                            }
                          )
                        }
                      )
                    }
                  ),
                  /* Section 4: Demographics */
                  a!sectionLayout(
                    label: "Demographics",
                    contents: {
                      a!dropdownField(
                        label: "Are you Hispanic or Latino?",
                        placeholder: "-Select an option-",
                        choiceLabels: { "Yes", "No", "Decline to state" },
                        choiceValues: { "Yes", "No", "Decline to state" },
                        value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{9627d6c7-f6d2-4e33-bb15-2fcc3b256d3b}ishispanicorlatino'],
                        saveInto: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{9627d6c7-f6d2-4e33-bb15-2fcc3b256d3b}ishispanicorlatino'],
                        required: true
                      ),
                      a!dropdownField(
                        label: "What is your race? Select one.",
                        placeholder: "-Select-",
                        choiceLabels: {
                          "American Indian or Alaska Native",
                          "Asian",
                          "Black or African American",
                          "Native Hawaiian or Other Pacific Islander",
                          "White",
                          "Two or More Races",
                          "Decline to state"
                        },
                        choiceValues: {
                          "American Indian or Alaska Native",
                          "Asian",
                          "Black or African American",
                          "Native Hawaiian or Other Pacific Islander",
                          "White",
                          "Two or More Races",
                          "Decline to state"
                        },
                        value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{f88dc1ef-f120-4bd3-8f7f-e6186d71457e}race'],
                        saveInto: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{f88dc1ef-f120-4bd3-8f7f-e6186d71457e}race'],
                        required: true
                      ),
                      a!dropdownField(
                        label: "Gender",
                        placeholder: "-Select an option-",
                        choiceLabels: {
                          "Female",
                          "Male",
                          "Non-Binary",
                          "Decline to state"
                        },
                        choiceValues: {
                          "Female",
                          "Male",
                          "Non-Binary",
                          "Decline to state"
                        },
                        value: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{5c58c460-b4ee-45a2-b7af-6c9e77bd26b4}gender'],
                        saveInto: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{5c58c460-b4ee-45a2-b7af-6c9e77bd26b4}gender'],
                        required: true
                      )
                    }
                  ),
                  /* Section 5: Attachments (Uploads to Staging Folder for Partitioning) */
                  a!sectionLayout(
                    label: "Attachments",
                    contents: {
                      a!fileUploadField(
                        label: "Resume",
                        instructions: "Upload candidate resume (PDF or DOCX, max 10 MB). Staged securely and partitioned into your applicant folder upon submission.",
                        target: cons!HRP_TEMP_DOCS_FOLDER,
                        maxSelections: 1,
                        value: local!applicantResumeDoc,
                        saveInto: {
                          local!applicantResumeDoc,
                          a!save(
                            ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{3a65946f-e5be-4ee4-8660-7513b2e9a1dd}resumeid'],
                            if(
                              a!isNullOrEmpty(save!value),
                              null,
                              tointeger(index(save!value, 1, null))
                            )
                          )
                        },
                        required: true,
                        validations: if(
                          a!isNullOrEmpty(fv!files),
                          null,
                          {
                            if(
                              not(
                                contains(
                                  { "pdf", "doc", "docx" },
                                  lower(fv!files[1].extension)
                                )
                              ),
                              "Resume must be a PDF or Word (.doc/.docx) document.",
                              null
                            ),
                            if(
                              fv!files[1].size > 10485760,
                              "Resume file size must be 10 MB or smaller.",
                              null
                            )
                          }
                        )
                      ),
                      a!fileUploadField(
                        label: "Cover Letter",
                        instructions: "Upload optional candidate cover letter (PDF or DOCX, max 10 MB).",
                        target: cons!HRP_TEMP_DOCS_FOLDER,
                        maxSelections: 1,
                        value: local!applicantCoverLetterDoc,
                        saveInto: {
                          local!applicantCoverLetterDoc,
                          a!save(
                            ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{9e318cb4-b639-4c6d-85ee-fbe26716e463}coverletterid'],
                            if(
                              a!isNullOrEmpty(save!value),
                              null,
                              tointeger(index(save!value, 1, null))
                            )
                          )
                        },
                        validations: if(
                          a!isNullOrEmpty(fv!files),
                          null,
                          {
                            if(
                              not(
                                contains(
                                  { "pdf", "doc", "docx" },
                                  lower(fv!files[1].extension)
                                )
                              ),
                              "Cover letter must be a PDF or Word (.doc/.docx) document.",
                              null
                            ),
                            if(
                              fv!files[1].size > 10485760,
                              "Cover letter file size must be 10 MB or smaller.",
                              null
                            )
                          }
                        )
                      )
                    }
                  ),
                  /* Form Action Buttons */
                  a!buttonLayout(
                    primaryButtons: {
                      a!buttonWidget(
                        label: if(
                          local!isSubmitting,
                          "SUBMITTING...",
                          "SUBMIT APPLICATION"
                        ),
                        submit: false,
                        style: "SOLID",
                        validate: true,
                        validationGroup: "APP_SUBMIT",
                        disabled: local!isSubmitting,
                        saveInto: a!localVariables(
                          local!firstName: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{6a008252-cbe1-43d2-bd98-52382457c5d3}firstname'],
                          local!lastName: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{d6497982-1e24-4f8f-9c58-a9eaeef342df}lastname'],
                          local!email: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{8a382ad8-abab-48fc-aa1e-597c1b9505a4}email'],
                          local!phone: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber'],
                          local!univ: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{04da25d4-110e-49dc-9fba-7aed8c8807b2}university'],
                          local!major: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{961b97db-a886-42d7-bd78-b56d54aced54}major'],
                          local!degree: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{e7963cda-079f-4607-89f9-d286c52cbc32}degreelevel'],
                          local!gradDate: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{1c02c69e-ff35-4f0e-b49b-e9b7799b0410}graduationdate'],
                          local!yearInProg: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{665787e2-4ea9-46f8-ae20-08d54c21fa5a}yearinprogram'],
                          local!hispanic: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{9627d6c7-f6d2-4e33-bb15-2fcc3b256d3b}ishispanicorlatino'],
                          local!race: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{f88dc1ef-f120-4bd3-8f7f-e6186d71457e}race'],
                          local!gender: ri!applicantProfile['recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{5c58c460-b4ee-45a2-b7af-6c9e77bd26b4}gender'],
                          local!isFormComplete: and(
                            not(local!isSubmitting),
                            not(a!isNullOrEmpty(local!firstName)),
                            not(a!isNullOrEmpty(local!lastName)),
                            not(a!isNullOrEmpty(local!email)),
                            local!email = local!confirmEmail,
                            not(a!isNullOrEmpty(local!phone)),
                            not(a!isNullOrEmpty(local!univ)),
                            not(a!isNullOrEmpty(local!major)),
                            not(a!isNullOrEmpty(local!degree)),
                            not(a!isNullOrEmpty(local!gradDate)),
                            not(a!isNullOrEmpty(local!yearInProg)),
                            not(a!isNullOrEmpty(local!hispanic)),
                            not(a!isNullOrEmpty(local!race)),
                            not(a!isNullOrEmpty(local!gender)),
                            not(
                              a!isNullOrEmpty(local!applicantResumeDoc)
                            )
                          ),
                          if(
                            not(local!isFormComplete),
                            {},
                            {
                              a!save(local!isSubmitting, true),
                              a!save(
                                ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{1ed79085-c181-4099-8b7b-b7a3b42ffcd7}positionid'],
                                index(
                                  ri!selectedPosition,
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
                                  null
                                )
                              ),
                              a!save(
                                ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{c7171a07-b73a-4545-be99-b9d5e546a09c}jobtitle'],
                                index(
                                  ri!selectedPosition,
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle',
                                  null
                                )
                              ),
                              a!save(
                                ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{982a52bb-60c8-49fa-aab0-0823b7fc4ada}firstname'],
                                local!firstName
                              ),
                              a!save(
                                ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{17478f83-b149-4bbb-970e-02c8c6047dbd}lastname'],
                                local!lastName
                              ),
                              a!submitUploadedFiles(),
                              a!startProcess(
                                processModel: cons!HRP_PM_SUBMIT_INTERN_APPLICATION,
                                processParameters: {
                                  applicantProfile: ri!applicantProfile,
                                  applicationSubmission: ri!applicationSubmission,
                                  selectedPosition: ri!selectedPosition
                                },
                                onSuccess: {
                                  a!save(local!isSubmitting, false),
                                  ri!onSubmitSuccess
                                },
                                onError: a!save(local!isSubmitting, false)
                              )
                            }
                          )
                        )
                      )
                    },
                    secondaryButtons: {
                      a!buttonWidget(
                        label: "BACK TO POSITIONS",
                        style: "OUTLINE",
                        validate: false,
                        disabled: local!isSubmitting,
                        saveInto: ri!onCancel
                      )
                    }
                  )
                }
              )
            }
          ),
          /* Fluid Right Spacer (auto-balances on ultrawide monitors) */
          a!columnLayout(contents: {})
        }
      )
    }
  )
)
