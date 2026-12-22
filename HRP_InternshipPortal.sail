a!localVariables(
  local!isApplying: false,
  local!selectedPositionLocal: null,
  local!searchTerm: "",
  local!selectedTaskforceFilter: "ALL",
  local!selectedLevelFilter: "ALL",
  local!submissionBanner: "",

  /* 1. Unfiltered active positions for stable Taskforce dropdown choices */
  local!allActivePositions: a!queryRecordType(
    recordType: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request',
    fields: {
      'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce'
    },
    filters: a!queryFilter(
      field: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status',
      operator: "IN",
      value: {"Active", "Approved"}
    ),
    pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 500)
  ).data,

  local!rawTaskforces: reject(
    fn!isnull,
    index(
      local!allActivePositions,
      'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce',
      {}
    )
  ),
  local!taskforceOptions: union(local!rawTaskforces, local!rawTaskforces),

  /* 2. Filtered & keyword-searched active positions for the 3-pane browser */
  local!openPositionsSubset: a!refreshVariable(
    value: a!queryRecordType(
      recordType: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request',
      fields: {
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{900adaaa-7da0-4dab-968a-d2b5cce17a18}folderid'
      },
      filters: a!queryLogicalExpression(
        operator: "AND",
        logicalExpressions: reject(
          fn!isnull,
          {
            if(
              a!isNullOrEmpty(trim(local!searchTerm)),
              null,
              a!queryLogicalExpression(
                operator: "OR",
                filters: {
                  a!queryFilter(
                    field: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle',
                    operator: "includes",
                    value: trim(local!searchTerm)
                  ),
                  a!queryFilter(
                    field: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce',
                    operator: "includes",
                    value: trim(local!searchTerm)
                  ),
                  a!queryFilter(
                    field: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit',
                    operator: "includes",
                    value: trim(local!searchTerm)
                  ),
                  a!queryFilter(
                    field: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills',
                    operator: "includes",
                    value: trim(local!searchTerm)
                  )
                }
              )
            )
          }
        ),
        filters: reject(
          fn!isnull,
          {
            a!queryFilter(
              field: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status',
              operator: "IN",
              value: {"Active", "Approved"}
            ),
            if(
              local!selectedTaskforceFilter = "ALL",
              null,
              a!queryFilter(
                field: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce',
                operator: "=",
                value: local!selectedTaskforceFilter
              )
            ),
            if(
              local!selectedLevelFilter = "ALL",
              null,
              a!queryFilter(
                field: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel',
                operator: "=",
                value: local!selectedLevelFilter
              )
            )
          }
        )
      ),
      pagingInfo: a!pagingInfo(
        startIndex: 1,
        batchSize: 500,
        sort: a!sortInfo(
          field: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
          ascending: false
        )
      )
    )
  ),
  local!positionsList: local!openPositionsSubset.data,

  /* Resolve active position in the 3rd pane */
  local!activePosition: if(
    a!isNullOrEmpty(local!positionsList),
    null,
    if(
      and(
        not(a!isNullOrEmpty(local!selectedPositionLocal)),
        contains(
          index(
            local!positionsList,
            'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
            {}
          ),
          index(
            local!selectedPositionLocal,
            'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
            null
          )
        )
      ),
      local!selectedPositionLocal,
      local!positionsList[1]
    )
  ),

  if(
    local!isApplying,
    /* ================================================================
       VIEW 2: CANDIDATE APPLICATION INTAKE FORM
       ================================================================ */
    rule!HRP_SubmitApplicationForm(
      applicantProfile: ri!applicantProfile,
      applicationSubmission: ri!applicationSubmission,
      selectedPosition: ri!selectedPosition,
      onCancel: a!save(local!isApplying, false),
      onSubmitSuccess: {
        a!save(
          local!submissionBanner,
          "Application submitted for '" & index(
            ri!selectedPosition,
            'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle',
            "Internship Position"
          ) & "'! Your resume and materials have been received."
        ),
        a!save(
          ri!applicantProfile,
          'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile'()
        ),
        a!save(
          ri!applicationSubmission,
          'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission'()
        ),
        a!save(local!isApplying, false)
      }
    ),

    /* ================================================================
       VIEW 1: THREE-PANE POSITION BROWSER & DETAILS
       ================================================================ */
    a!headerContentLayout(
      header: a!cardLayout(
        contents: {
          if(
            a!isNullOrEmpty(local!submissionBanner),
            {},
            a!cardLayout(
              contents: {
                a!columnsLayout(
                  alignVertical: "MIDDLE",
                  columns: {
                    a!columnLayout(
                      contents: {
                        a!richTextDisplayField(
                          value: {
                            a!richTextIcon(icon: "check-circle", color: "POSITIVE"),
                            " ",
                            a!richTextItem(
                              text: local!submissionBanner,
                              style: "STRONG",
                              color: "POSITIVE"
                            )
                          }
                        )
                      }
                    ),
                    a!columnLayout(
                      width: "AUTO",
                      contents: {
                        a!buttonArrayLayout(
                          align: "END",
                          buttons: {
                            a!buttonWidget(
                              label: "Dismiss",
                              size: "SMALL",
                              style: "OUTLINE",
                              saveInto: a!save(local!submissionBanner, "")
                            )
                          }
                        )
                      }
                    )
                  }
                )
              },
              style: "INFO",
              shape: "ROUNDED",
              padding: "STANDARD",
              marginBelow: "STANDARD"
            )
          ),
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
          stackWhen: {"PHONE", "TABLET_PORTRAIT"},
          columns: {
            /* ----------------------------------------------------------
               PANE 1: Search & Taskforce Filters (MEDIUM)
               ---------------------------------------------------------- */
            a!columnLayout(
              width: "MEDIUM",
              contents: {
                a!cardLayout(
                  contents: {
                    a!richTextDisplayField(
                      value: {
                        a!richTextItem(
                          text: "Filter Openings",
                          style: "STRONG",
                          size: "MEDIUM"
                        )
                      }
                    ),
                    a!textField(
                      label: "Search Positions",
                      placeholder: "Title, unit, or keywords...",
                      value: local!searchTerm,
                      saveInto: local!searchTerm,
                      refreshAfter: "KEYPRESS"
                    ),
                    a!dropdownField(
                      label: "Taskforce",
                      choiceLabels: append({"All Taskforces"}, local!taskforceOptions),
                      choiceValues: append({"ALL"}, local!taskforceOptions),
                      value: local!selectedTaskforceFilter,
                      saveInto: {
                        a!save(local!selectedTaskforceFilter, save!value),
                        a!save(local!selectedPositionLocal, null)
                      }
                    ),
                    a!dropdownField(
                      label: "Internship Level",
                      choiceLabels: {"All Levels", "Undergraduate", "Graduate", "PhD"},
                      choiceValues: {"ALL", "Undergraduate", "Graduate", "PhD"},
                      value: local!selectedLevelFilter,
                      saveInto: {
                        a!save(local!selectedLevelFilter, save!value),
                        a!save(local!selectedPositionLocal, null)
                      }
                    ),
                    a!buttonLayout(
                      primaryButtons: {
                        a!buttonWidget(
                          label: "Reset Filters",
                          style: "OUTLINE",
                          size: "SMALL",
                          saveInto: {
                            a!save(local!searchTerm, ""),
                            a!save(local!selectedTaskforceFilter, "ALL"),
                            a!save(local!selectedLevelFilter, "ALL"),
                            a!save(local!selectedPositionLocal, null)
                          }
                        )
                      }
                    ),
                    a!cardLayout(
                      contents: {
                        a!richTextDisplayField(
                          value: {
                            a!richTextItem(text: "Open Positions: ", color: "SECONDARY"),
                            a!richTextItem(
                              text: tostring(length(local!positionsList)),
                              style: "STRONG",
                              color: "POSITIVE"
                            )
                          }
                        )
                      },
                      padding: "STANDARD",
                      style: "TRANSPARENT",
                      marginBelow: "NONE"
                    )
                  },
                  padding: "STANDARD",
                  showBorder: true,
                  shape: "ROUNDED"
                )
              }
            ),

            /* ----------------------------------------------------------
               PANE 2: Scrollable Position Cards List (MEDIUM_PLUS)
               ---------------------------------------------------------- */
            a!columnLayout(
              width: "MEDIUM_PLUS",
              contents: {
                a!sectionLayout(
                  label: "Available Openings (" & count(local!positionsList) & ")",
                  contents: {
                    if(
                      a!isNullOrEmpty(local!positionsList),
                      a!cardLayout(
                        contents: {
                          a!richTextDisplayField(
                            align: "CENTER",
                            value: {
                              a!richTextItem(text: "No matching positions found.", style: "STRONG"),
                              char(10),
                              a!richTextItem(text: "Try adjusting your search or filter selections.", color: "SECONDARY")
                            }
                          )
                        },
                        padding: "MORE",
                        showBorder: true,
                        shape: "ROUNDED"
                      ),
                      a!forEach_26r10(
                        items: local!positionsList,
                        expression: a!localVariables(
                          local!currentId: fv!item['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid'],
                          local!isCurrentSelected: tointeger(
                            index(
                              local!activePosition,
                              'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
                              -1
                            )
                          ) = tointeger(local!currentId),
                          a!cardLayout(
                            contents: {
                              a!richTextDisplayField(
                                value: {
                                  a!richTextItem(
                                    text: fv!item['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'],
                                    size: "MEDIUM",
                                    style: "STRONG"
                                  ),
                                  char(10),
                                  a!richTextItem(
                                    text: a!defaultValue(
                                      fv!item['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce'],
                                      ""
                                    ) & if(
                                      a!isNullOrEmpty(
                                        fv!item['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit']
                                      ),
                                      "",
                                      " • " & fv!item['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit']
                                    ),
                                    color: "STANDARD",
                                    style: "EMPHASIS"
                                  ),
                                  char(10),
                                  char(10),
                                  a!richTextItem(text: "Level: ", style: "STRONG"),
                                  a!richTextItem(
                                    text: a!defaultValue(
                                      fv!item['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel'],
                                      "All Levels"
                                    )
                                  )
                                }
                              )
                            },
                            link: a!dynamicLink(
                              saveInto: {
                                a!save(local!selectedPositionLocal, fv!item),
                                a!save(ri!selectedPosition, fv!item)
                              }
                            ),
                            marginBelow: "STANDARD",
                            style: if(local!isCurrentSelected, "ACCENT", "NONE"),
                            showBorder: true,
                            padding: "MORE",
                            shape: "ROUNDED"
                          )
                        )
                      )
                    )
                  }
                )
              }
            ),

            /* ----------------------------------------------------------
               PANE 3: Position Specifications & Apply Action (WIDE_PLUS)
               ---------------------------------------------------------- */
            a!columnLayout(
              width: "WIDE_PLUS",
              contents: {
                if(
                  a!isNullOrEmpty(local!activePosition),
                  a!richTextDisplayField(
                    value: a!richTextItem(
                      text: "Select a position from the middle column to view details and apply.",
                      style: "EMPHASIS"
                    )
                  ),
                  a!cardLayout(
                    contents: {
                      a!sectionLayout(
                        label: "Position Specifications",
                        contents: {
                          a!columnsLayout(
                            columns: {
                              a!columnLayout(
                                contents: {
                                  a!textField(
                                    label: "Position Title",
                                    value: local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'],
                                    readOnly: true
                                  ),
                                  a!textField(
                                    label: "Taskforce",
                                    value: local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce'],
                                    readOnly: true
                                  ),
                                  a!textField(
                                    label: "Internship Level",
                                    value: a!defaultValue(
                                      local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel'],
                                      "All Levels"
                                    ),
                                    readOnly: true
                                  )
                                }
                              ),
                              a!columnLayout(
                                contents: {
                                  a!textField(
                                    label: "Unit",
                                    value: local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit'],
                                    readOnly: true
                                  ),
                                  a!textField(
                                    label: "Location",
                                    value: a!defaultValue(
                                      local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation'],
                                      "255 Greenwich Street, New York, NY"
                                    ),
                                    readOnly: true
                                  ),
                                  a!textField(
                                    label: "Application Deadline",
                                    value: if(
                                      a!isNullOrEmpty(
                                        local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline']
                                      ),
                                      "Open Until Filled",
                                      text(
                                        local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline'],
                                        "mmm d, yyyy"
                                      )
                                    ),
                                    readOnly: true
                                  )
                                }
                              )
                            }
                          ),
                          a!paragraphField(
                            label: "About the Unit",
                            value: a!defaultValue(
                              local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription'],
                              "No unit overview provided."
                            ),
                            readOnly: true
                          ),
                          a!paragraphField(
                            label: "Description of Intern Project",
                            value: a!defaultValue(
                              local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription'],
                              "No project summary provided."
                            ),
                            readOnly: true
                          ),
                          a!paragraphField(
                            label: "Required Skills",
                            value: a!defaultValue(
                              local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills'],
                              "No specific skills listed."
                            ),
                            readOnly: true
                          ),
                          a!buttonLayout(
                            primaryButtons: {
                              a!buttonWidget(
                                label: "APPLY NOW",
                                style: "SOLID",
                                saveInto: {
                                  a!save(ri!selectedPosition, local!activePosition),
                                  a!save(
                                    ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{1ed79085-c181-4099-8b7b-b7a3b42ffcd7}positionid'],
                                    local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid']
                                  ),
                                  a!save(
                                    ri!applicationSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{c7171a07-b73a-4545-be99-b9d5e546a09c}jobtitle'],
                                    local!activePosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle']
                                  ),
                                  a!save(local!isApplying, true)
                                }
                              )
                            }
                          )
                        }
                      )
                    },
                    padding: "MORE",
                    showBorder: true,
                    shape: "ROUNDED"
                  )
                )
              }
            )
          }
        )
      }
    )
  )
)
