a!localVariables(
  local!selectedTab: 1,
  local!selectedTaskforceFilter: "ALL",
  local!selectedStatusFilter: "ALL",
  local!searchCandidate: "",
  local!onlyConflictsFilter: false,
  local!statusBanner: "",
  /* Batch Candidate Selection State */
  local!selectedSubmissionIdsForBatch: {},
  local!batchTargetStatus: "Selected",
  /* Master-Detail Selection State */
  local!selectedSubmissionId: null,
  local!detailStatus: "Recommended for Hire",
  local!detailPmaComment: "",
  local!activeDocView: "RESUME",
  local!showFullPositionInPane: true,
  /* Position Governance Inspector & Edit State (Tab 2) */
  local!inspectedPositionId: null,
  local!isEditingPosition: false,
  local!editJobTitle: "",
  local!editTaskforce: "",
  local!editUnit: "",
  local!editLevel: "",
  local!editLocation: "",
  local!editDeadline: null,
  local!editUnitDesc: "",
  local!editProjectDesc: "",
  local!editSkills: "",
  local!editPmaComments: "",
  /* 1. Unfiltered Taskforce Choices */
  local!allTaskforcesRaw: reject(
    fn!isnull,
    index(
      a!queryRecordType(
        recordType: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request',
        fields: {
          'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce'
        },
        pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 500)
      ).data,
      'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce',
      {}
    )
  ),
  local!taskforceChoices: union(
    local!allTaskforcesRaw,
    local!allTaskforcesRaw
  ),
  /* 2. All Positions Lookup (Explicitly Selecting All Fields + Comments) */
  local!allPositions: a!refreshVariable(
    value: a!queryRecordType(
      recordType: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request',
      fields: {
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{900adaaa-7da0-4dab-968a-d2b5cce17a18}folderid'
      },
      filters: if(
        local!selectedTaskforceFilter = "ALL",
        null,
        a!queryFilter(
          field: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce',
          operator: "=",
          value: local!selectedTaskforceFilter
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
    ).data,
    refreshAlways: true
  ),
  local!pendingPositions: index(
    local!allPositions,
    wherecontains(
      { "Pending PMA Approval" },
      touniformstring(
        index(
          local!allPositions,
          'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status',
          {}
        )
      )
    ),
    {}
  ),
  /* 3. Database Aggregation Query for Agency-Wide KPI Cards */
  local!statusAggregations: a!refreshVariable(
    value: a!queryRecordType(
      recordType: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission',
      fields: a!aggregationFields(
        groupings: {
          a!grouping(
            field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus',
            alias: "status"
          )
        },
        measures: {
          a!measure_26r9(
            field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid',
            function: "COUNT",
            alias: "totalCount"
          )
        }
      ),
      filters: if(
        local!selectedTaskforceFilter = "ALL",
        null,
        a!queryFilter(
          field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{1ed79085-c181-4099-8b7b-b7a3b42ffcd7}positionid',
          operator: "IN",
          value: a!localVariables(
            local!posIds: index(
              local!allPositions,
              'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
              {}
            ),
            if(
              a!isNullOrEmpty(local!posIds),
              { -1 },
              tointeger(local!posIds)
            )
          )
        )
      ),
      pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 50)
    ).data,
    refreshAlways: true
  ),
  local!recommendedCount: a!localVariables(
    local!idx: index(
      wherecontains(
        { "Recommended for Hire" },
        touniformstring(index(local!statusAggregations, "status", {}))
      ),
      1,
      0
    ),
    if(local!idx > 0, tointeger(local!statusAggregations[local!idx].totalCount), 0)
  ),
  local!underConsiderationCount: a!localVariables(
    local!idx: index(
      wherecontains(
        { "Under Consideration" },
        touniformstring(index(local!statusAggregations, "status", {}))
      ),
      1,
      0
    ),
    if(local!idx > 0, tointeger(local!statusAggregations[local!idx].totalCount), 0)
  ),
  local!selectedCount: a!localVariables(
    local!idx: index(
      wherecontains(
        { "Selected" },
        touniformstring(index(local!statusAggregations, "status", {}))
      ),
      1,
      0
    ),
    if(local!idx > 0, tointeger(local!statusAggregations[local!idx].totalCount), 0)
  ),
  /* 4. Multi-Role Conflict Applicant IDs (Live Count of Active Applications >= 2) */
  local!conflictAggregations: a!refreshVariable(
    value: a!queryRecordType(
      recordType: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission',
      fields: a!aggregationFields(
        groupings: {
          a!grouping(
            field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{73367717-0277-4e60-b639-c993ea3d8c9b}applicantid',
            alias: "applicantId"
          )
        },
        measures: {
          a!measure_26r9(
            field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid',
            function: "COUNT",
            alias: "activeCount"
          )
        }
      ),
      filters: a!queryFilter(
        field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus',
        operator: "IN",
        value: { "Under Consideration", "Recommended for Hire", "Selected" }
      ),
      pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 500)
    ).data,
    refreshAlways: true
  ),
  local!conflictApplicantIds: tointeger(
    index(
      local!conflictAggregations,
      "applicantId",
      {}
    )[
      where(
        a!forEach_26r10(
          items: local!conflictAggregations,
          expression: tointeger(fv!item.activeCount) >= 2
        )
      )
    ]
  ),
  /* 5. Agency-Wide Application Submissions Query */
  local!rawSubmissions: a!refreshVariable(
    value: a!queryRecordType(
      recordType: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission',
      fields: {
        'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid',
        'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{1ed79085-c181-4099-8b7b-b7a3b42ffcd7}positionid',
        'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{73367717-0277-4e60-b639-c993ea3d8c9b}applicantid',
        'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{982a52bb-60c8-49fa-aab0-0823b7fc4ada}firstname',
        'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{17478f83-b149-4bbb-970e-02c8c6047dbd}lastname',
        'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{3a65946f-e5be-4ee4-8660-7513b2e9a1dd}resumeid',
        'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{9e318cb4-b639-4c6d-85ee-fbe26716e463}coverletterid',
        'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus',
        'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{c7171a07-b73a-4545-be99-b9d5e546a09c}jobtitle'
      },
      filters: a!queryLogicalExpression(
        operator: "AND",
        filters: reject(
          fn!isnull,
          {
            if(
              local!selectedTaskforceFilter = "ALL",
              null,
              a!queryFilter(
                field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{1ed79085-c181-4099-8b7b-b7a3b42ffcd7}positionid',
                operator: "IN",
                value: a!localVariables(
                  local!posIds: index(
                    local!allPositions,
                    'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
                    {}
                  ),
                  if(
                    a!isNullOrEmpty(local!posIds),
                    { -1 },
                    tointeger(local!posIds)
                  )
                )
              )
            ),
            if(
              local!selectedStatusFilter = "ALL",
              null,
              a!queryFilter(
                field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus',
                operator: "=",
                value: local!selectedStatusFilter
              )
            ),
            if(
              not(local!onlyConflictsFilter),
              null,
              a!queryFilter(
                field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{73367717-0277-4e60-b639-c993ea3d8c9b}applicantid',
                operator: "IN",
                value: if(
                  a!isNullOrEmpty(local!conflictApplicantIds),
                  { -1 },
                  local!conflictApplicantIds
                )
              )
            )
          }
        )
      ),
      pagingInfo: a!pagingInfo(
        startIndex: 1,
        batchSize: 500,
        sort: a!sortInfo(
          field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid',
          ascending: false
        )
      )
    ).data,
    refreshAlways: true
  ),
  /* Full-Name Case-Insensitive Search Filter */
  local!filteredSubmissions: if(
    a!isNullOrEmpty(trim(local!searchCandidate)),
    local!rawSubmissions,
    index(
      local!rawSubmissions,
      where(
        a!forEach_26r10(
          items: local!rawSubmissions,
          expression: like(
            lower(
              trim(
                fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{982a52bb-60c8-49fa-aab0-0823b7fc4ada}firstname'] & " " & fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{17478f83-b149-4bbb-970e-02c8c6047dbd}lastname']
              )
            ),
            "*" & lower(trim(local!searchCandidate)) & "*"
          )
        )
      ),
      {}
    )
  ),
  /* Selected Submissions for Batch Final Decision */
  local!batchSelectedRecords: if(
    a!isNullOrEmpty(local!selectedSubmissionIdsForBatch),
    {},
    index(
      local!filteredSubmissions,
      where(
        a!forEach_26r10(
          items: local!filteredSubmissions,
          expression: contains(
            tointeger(local!selectedSubmissionIdsForBatch),
            tointeger(
              fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid']
            )
          )
        )
      ),
      {}
    )
  ),
  /* Selected Submission & Queue Index */
  local!selectedQueueIdx: if(
    a!isNullOrEmpty(local!selectedSubmissionId),
    0,
    index(
      wherecontains(
        { tointeger(local!selectedSubmissionId) },
        tointeger(
          index(
            local!filteredSubmissions,
            'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid',
            {}
          )
        )
      ),
      1,
      0
    )
  ),
  local!selectedSubmission: if(
    local!selectedQueueIdx > 0,
    local!filteredSubmissions[local!selectedQueueIdx],
    null
  ),
  /* Inspected Position for Tab 2 Full Spec & Edit/Close/Reopen Governance */
  local!inspectedPositionIdx: if(
    a!isNullOrEmpty(local!inspectedPositionId),
    0,
    index(
      wherecontains(
        { tointeger(local!inspectedPositionId) },
        tointeger(
          index(
            local!allPositions,
            'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
            {}
          )
        )
      ),
      1,
      0
    )
  ),
  local!inspectedPosition: if(
    local!inspectedPositionIdx > 0,
    local!allPositions[local!inspectedPositionIdx],
    null
  ),
  /* Full Applicant Profile Query */
  local!selectedApplicantProfile: if(
    a!isNullOrEmpty(local!selectedSubmission),
    null,
    a!localVariables(
      local!selAppId: a!defaultValue(
        tointeger(
          local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{73367717-0277-4e60-b639-c993ea3d8c9b}applicantid']
        ),
        -1
      ),
      if(
        local!selAppId = -1,
        null,
        index(
          a!queryRecordType(
            recordType: 'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile',
            fields: {
              'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{90962194-d914-45ec-ab2e-4a51d823dd3c}applicantid',
              'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{8a382ad8-abab-48fc-aa1e-597c1b9505a4}email',
              'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber',
              'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{04da25d4-110e-49dc-9fba-7aed8c8807b2}university',
              'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{e7963cda-079f-4607-89f9-d286c52cbc32}degreelevel',
              'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{665787e2-4ea9-46f8-ae20-08d54c21fa5a}yearinprogram',
              'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{961b97db-a886-42d7-bd78-b56d54aced54}major',
              'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{1c02c69e-ff35-4f0e-b49b-e9b7799b0410}graduationdate',
              'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a462f57c-3e59-40f2-b339-644078a9ae4d}activeconsiderationcount'
            },
            filters: a!queryFilter(
              field: 'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{90962194-d914-45ec-ab2e-4a51d823dd3c}applicantid',
              operator: "=",
              value: local!selAppId
            ),
            pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 1)
          ).data,
          1,
          null
        )
      )
    )
  ),
  /* All Applications by Selected Candidate Across Agency */
  local!candidateOtherApplications: if(
    a!isNullOrEmpty(local!selectedSubmission),
    {},
    a!localVariables(
      local!selAppId: a!defaultValue(
        tointeger(
          local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{73367717-0277-4e60-b639-c993ea3d8c9b}applicantid']
        ),
        -1
      ),
      if(
        local!selAppId = -1,
        {},
        a!queryRecordType(
          recordType: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission',
          fields: {
            'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid',
            'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{1ed79085-c181-4099-8b7b-b7a3b42ffcd7}positionid',
            'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{c7171a07-b73a-4545-be99-b9d5e546a09c}jobtitle',
            'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus'
          },
          filters: a!queryFilter(
            field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{73367717-0277-4e60-b639-c993ea3d8c9b}applicantid',
            operator: "=",
            value: local!selAppId
          ),
          pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 50)
        ).data
      )
    )
  ),
  /* Conflict Count in Current View */
  local!conflictCount: a!localVariables(
    local!viewApplicantIds: reject(
      fn!isnull,
      tointeger(
        index(
          local!filteredSubmissions,
          'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{73367717-0277-4e60-b639-c993ea3d8c9b}applicantid',
          {}
        )
      )
    ),
    length(
      intersection(
        tointeger(local!conflictApplicantIds),
        union(local!viewApplicantIds, local!viewApplicantIds)
      )
    )
  ),
  a!headerContentLayout(
    header: a!cardLayout(
      contents: {
        a!columnsLayout(
          alignVertical: "MIDDLE",
          columns: {
            a!columnLayout(
              contents: {
                a!richTextDisplayField(
                  value: {
                    a!richTextItem(
                      text: "PMA Agency-Wide Internship Governance Portal",
                      size: "LARGE",
                      style: "STRONG"
                    ),
                    char(10),
                    a!richTextItem(
                      text: "Approve & activate position requisitions, edit details, close or reopen positions, log governance comments, and authorize final selections.",
                      color: "SECONDARY",
                      style: "EMPHASIS"
                    )
                  }
                )
              }
            ),
            a!columnLayout(
              width: "MEDIUM",
              contents: {
                a!dropdownField(
                  label: "Filter By Taskforce",
                  choiceLabels: append({ "All Taskforces" }, local!taskforceChoices),
                  choiceValues: append({ "ALL" }, local!taskforceChoices),
                  value: local!selectedTaskforceFilter,
                  saveInto: {
                    a!save(local!selectedTaskforceFilter, save!value),
                    a!save(local!selectedSubmissionId, null),
                    a!save(local!selectedSubmissionIdsForBatch, {}),
                    a!save(local!inspectedPositionId, null),
                    a!save(local!isEditingPosition, false)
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
      if(
        a!isNullOrEmpty(local!statusBanner),
        {},
        a!cardLayout(
          contents: {
            a!richTextDisplayField(
              value: {
                a!richTextIcon(icon: "check-circle", color: "ACCENT"),
                " ",
                a!richTextItem(
                  text: local!statusBanner,
                  style: "STRONG",
                  color: "ACCENT"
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
      /* Clickable Agency-Wide KPI Cards */
      a!columnsLayout(
        columns: {
          a!columnLayout(
            contents: {
              a!cardLayout(
                contents: {
                  a!richTextDisplayField(
                    value: {
                      a!richTextItem(text: "RECOMMENDED FOR HIRE", size: "SMALL", color: "SECONDARY", style: "STRONG"),
                      char(10),
                      a!richTextIcon(icon: "thumbs-up", color: "ACCENT"),
                      " ",
                      a!richTextItem(text: tostring(local!recommendedCount), size: "LARGE", style: "STRONG", color: "ACCENT")
                    }
                  )
                },
                link: a!dynamicLink(
                  saveInto: {
                    a!save(local!selectedTab, 1),
                    a!save(local!selectedStatusFilter, "Recommended for Hire"),
                    a!save(local!onlyConflictsFilter, false),
                    a!save(local!selectedSubmissionId, null)
                  }
                ),
                style: if(and(local!selectedTab = 1, local!selectedStatusFilter = "Recommended for Hire"), "INFO", "NONE"),
                padding: "STANDARD",
                showBorder: true,
                shape: "ROUNDED"
              )
            }
          ),
          a!columnLayout(
            contents: {
              a!cardLayout(
                contents: {
                  a!richTextDisplayField(
                    value: {
                      a!richTextItem(text: "MULTI-ROLE CONFLICTS", size: "SMALL", color: "SECONDARY", style: "STRONG"),
                      char(10),
                      a!richTextIcon(icon: "exclamation-triangle", color: "NEGATIVE"),
                      " ",
                      a!richTextItem(
                        text: tostring(local!conflictCount),
                        size: "LARGE",
                        style: "STRONG",
                        color: if(local!conflictCount > 0, "NEGATIVE", "STANDARD")
                      )
                    }
                  )
                },
                link: a!dynamicLink(
                  saveInto: {
                    a!save(local!selectedTab, 1),
                    a!save(local!selectedStatusFilter, "ALL"),
                    a!save(local!onlyConflictsFilter, true),
                    a!save(local!selectedSubmissionId, null)
                  }
                ),
                style: if(and(local!selectedTab = 1, local!onlyConflictsFilter), "WARN", "NONE"),
                padding: "STANDARD",
                showBorder: true,
                shape: "ROUNDED"
              )
            }
          ),
          a!columnLayout(
            contents: {
              a!cardLayout(
                contents: {
                  a!richTextDisplayField(
                    value: {
                      a!richTextItem(text: "UNDER CONSIDERATION", size: "SMALL", color: "SECONDARY", style: "STRONG"),
                      char(10),
                      a!richTextIcon(icon: "user-clock", color: "ACCENT"),
                      " ",
                      a!richTextItem(text: tostring(local!underConsiderationCount), size: "LARGE", style: "STRONG", color: "ACCENT")
                    }
                  )
                },
                link: a!dynamicLink(
                  saveInto: {
                    a!save(local!selectedTab, 1),
                    a!save(local!selectedStatusFilter, "Under Consideration"),
                    a!save(local!onlyConflictsFilter, false),
                    a!save(local!selectedSubmissionId, null)
                  }
                ),
                style: if(and(local!selectedTab = 1, local!selectedStatusFilter = "Under Consideration"), "INFO", "NONE"),
                padding: "STANDARD",
                showBorder: true,
                shape: "ROUNDED"
              )
            }
          ),
          a!columnLayout(
            contents: {
              a!cardLayout(
                contents: {
                  a!richTextDisplayField(
                    value: {
                      a!richTextItem(text: "FINAL SELECTED", size: "SMALL", color: "SECONDARY", style: "STRONG"),
                      char(10),
                      a!richTextIcon(icon: "check-circle", color: "ACCENT"),
                      " ",
                      a!richTextItem(text: tostring(local!selectedCount), size: "LARGE", style: "STRONG", color: "ACCENT")
                    }
                  )
                },
                link: a!dynamicLink(
                  saveInto: {
                    a!save(local!selectedTab, 1),
                    a!save(local!selectedStatusFilter, "Selected"),
                    a!save(local!onlyConflictsFilter, false),
                    a!save(local!selectedSubmissionId, null)
                  }
                ),
                style: if(and(local!selectedTab = 1, local!selectedStatusFilter = "Selected"), "INFO", "NONE"),
                padding: "STANDARD",
                showBorder: true,
                shape: "ROUNDED"
              )
            }
          ),
          a!columnLayout(
            contents: {
              a!cardLayout(
                contents: {
                  a!richTextDisplayField(
                    value: {
                      a!richTextItem(text: "POSITION APPROVAL QUEUE", size: "SMALL", color: "SECONDARY", style: "STRONG"),
                      char(10),
                      a!richTextIcon(icon: "clipboard-check", color: "ACCENT"),
                      " ",
                      a!richTextItem(text: tostring(length(local!pendingPositions)), size: "LARGE", style: "STRONG", color: "ACCENT")
                    }
                  )
                },
                link: a!dynamicLink(
                  saveInto: a!save(local!selectedTab, 2)
                ),
                style: if(local!selectedTab = 2, "INFO", "NONE"),
                padding: "STANDARD",
                showBorder: true,
                shape: "ROUNDED"
              )
            }
          )
        },
        marginBelow: "STANDARD"
      ),
      /* Navigation Tabs */
      a!buttonArrayLayout(
        buttons: {
          a!buttonWidget(
            label: "Agency Candidate Decisions (" & length(local!filteredSubmissions) & ")",
            style: if(local!selectedTab = 1, "SOLID", "OUTLINE"),
            saveInto: {
              a!save(local!selectedTab, 1),
              a!save(local!selectedStatusFilter, "ALL"),
              a!save(local!onlyConflictsFilter, false),
              a!save(local!selectedSubmissionId, null)
            }
          ),
          a!buttonWidget(
            label: "Position Governance & Catalog (" & length(local!allPositions) & ")",
            style: if(local!selectedTab = 2, "SOLID", "OUTLINE"),
            saveInto: a!save(local!selectedTab, 2)
          )
        },
        marginBelow: "STANDARD"
      ),
      choose(
        local!selectedTab,
        /* ==============================================================
        TAB 1: SPLIT-SCREEN PMA FINAL SELECTION + BATCH ACTIONS
        ============================================================== */
        a!cardLayout(
          contents: {
            a!buttonArrayLayout(
              buttons: {
                a!buttonWidget(
                  label: "Recommended (" & local!recommendedCount & ")",
                  size: "SMALL",
                  style: if(local!selectedStatusFilter = "Recommended for Hire", "SOLID", "OUTLINE"),
                  saveInto: {
                    a!save(local!selectedStatusFilter, "Recommended for Hire"),
                    a!save(local!onlyConflictsFilter, false),
                    a!save(local!selectedSubmissionId, null)
                  }
                ),
                a!buttonWidget(
                  label: "Conflicts (" & local!conflictCount & ")",
                  size: "SMALL",
                  style: if(local!onlyConflictsFilter, "SOLID", "OUTLINE"),
                  saveInto: {
                    a!save(local!selectedStatusFilter, "ALL"),
                    a!save(local!onlyConflictsFilter, true),
                    a!save(local!selectedSubmissionId, null)
                  }
                ),
                a!buttonWidget(
                  label: "Selected (" & local!selectedCount & ")",
                  size: "SMALL",
                  style: if(local!selectedStatusFilter = "Selected", "SOLID", "OUTLINE"),
                  saveInto: {
                    a!save(local!selectedStatusFilter, "Selected"),
                    a!save(local!onlyConflictsFilter, false),
                    a!save(local!selectedSubmissionId, null)
                  }
                ),
                a!buttonWidget(
                  label: "Reset Filters",
                  size: "SMALL",
                  style: "OUTLINE",
                  saveInto: {
                    a!save(local!selectedTaskforceFilter, "ALL"),
                    a!save(local!selectedStatusFilter, "ALL"),
                    a!save(local!onlyConflictsFilter, false),
                    a!save(local!searchCandidate, ""),
                    a!save(local!selectedSubmissionId, null)
                  }
                )
              },
              marginBelow: "STANDARD"
            ),
            a!columnsLayout(
              columns: {
                a!columnLayout(
                  contents: {
                    a!dropdownField(
                      label: "Filter By Stage",
                      choiceLabels: {
                        "ALL",
                        "Recommended for Hire",
                        "Under Consideration",
                        "Pending Review",
                        "Selected",
                        "Rejected"
                      },
                      choiceValues: {
                        "ALL",
                        "Recommended for Hire",
                        "Under Consideration",
                        "Pending Review",
                        "Selected",
                        "Rejected"
                      },
                      value: local!selectedStatusFilter,
                      saveInto: {
                        a!save(local!selectedStatusFilter, save!value),
                        a!save(local!onlyConflictsFilter, false),
                        a!save(local!selectedSubmissionId, null)
                      }
                    )
                  }
                ),
                a!columnLayout(
                  contents: {
                    a!textField(
                      label: "Search All Candidates",
                      placeholder: "Search by candidate name...",
                      value: local!searchCandidate,
                      saveInto: local!searchCandidate,
                      refreshAfter: "KEYPRESS"
                    )
                  }
                )
              },
              marginBelow: "STANDARD"
            ),
            /* Batch Decision Toolbar */
            a!cardLayout(
              contents: {
                a!columnsLayout(
                  alignVertical: "MIDDLE",
                  columns: {
                    a!columnLayout(
                      contents: {
                        a!richTextDisplayField(
                          value: {
                            a!richTextIcon(icon: "users", color: "ACCENT"),
                            " ",
                            a!richTextItem(
                              text: length(local!selectedSubmissionIdsForBatch) & " candidate(s) selected for batch PMA action",
                              style: "STRONG"
                            )
                          }
                        )
                      }
                    ),
                    a!columnLayout(
                      width: "MEDIUM",
                      contents: {
                        a!dropdownField(
                          label: "Batch Target Stage",
                          labelPosition: "COLLAPSED",
                          choiceLabels: {
                            "Selected",
                            "Recommended for Hire",
                            "Under Consideration",
                            "Rejected"
                          },
                          choiceValues: {
                            "Selected",
                            "Recommended for Hire",
                            "Under Consideration",
                            "Rejected"
                          },
                          value: local!batchTargetStatus,
                          saveInto: local!batchTargetStatus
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
                              label: "Apply Batch Decision",
                              style: "SOLID",
                              color: "ACCENT",
                              size: "SMALL",
                              disabled: a!isNullOrEmpty(local!batchSelectedRecords),
                              saveInto: {
                                a!writeRecords(
                                  records: a!forEach_26r10(
                                    items: local!batchSelectedRecords,
                                    expression: a!update(
                                      data: fv!item,
                                      index: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus',
                                      value: local!batchTargetStatus
                                    )
                                  ),
                                  onSuccess: {
                                    a!save(
                                      local!statusBanner,
                                      "Batch-updated " & length(local!batchSelectedRecords) & " candidate(s) to '" & local!batchTargetStatus & "'."
                                    ),
                                    a!save(local!selectedSubmissionIdsForBatch, {})
                                  }
                                )
                              }
                            ),
                            a!buttonWidget(
                              label: "Clear Selection",
                              style: "OUTLINE",
                              size: "SMALL",
                              disabled: a!isNullOrEmpty(local!selectedSubmissionIdsForBatch),
                              saveInto: a!save(local!selectedSubmissionIdsForBatch, {})
                            )
                          }
                        )
                      }
                    )
                  }
                )
              },
              style: "NONE",
              padding: "STANDARD",
              showBorder: true,
              shape: "ROUNDED",
              marginBelow: "STANDARD"
            ),
            a!columnsLayout(
              columns: {
                /* LEFT QUEUE */
                a!columnLayout(
                  width: if(a!isNullOrEmpty(local!selectedSubmission), "AUTO", "MEDIUM"),
                  contents: {
                    a!gridLayout(
                      labelPosition: "COLLAPSED",
                      emptyGridMessage: "No candidate submissions match the current PMA filter.",
                      columnConfigs: if(
                        a!isNullOrEmpty(local!selectedSubmission),
                        {
                          a!gridLayoutColumnConfig(width: "ICON"),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 1),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2)
                        },
                        {
                          a!gridLayoutColumnConfig(width: "ICON"),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 1)
                        }
                      ),
                      headerCells: if(
                        a!isNullOrEmpty(local!selectedSubmission),
                        {
                          a!gridLayoutHeaderCell(label: "Select"),
                          a!gridLayoutHeaderCell(label: "Sub #"),
                          a!gridLayoutHeaderCell(label: "Candidate Name (Click to Review)"),
                          a!gridLayoutHeaderCell(label: "Position"),
                          a!gridLayoutHeaderCell(label: "Taskforce / Unit"),
                          a!gridLayoutHeaderCell(label: "Current Stage"),
                          a!gridLayoutHeaderCell(label: "PMA Final Action")
                        },
                        {
                          a!gridLayoutHeaderCell(label: "Batch"),
                          a!gridLayoutHeaderCell(label: "Candidate Queue"),
                          a!gridLayoutHeaderCell(label: "Stage")
                        }
                      ),
                      rows: a!forEach_26r10(
                        items: local!filteredSubmissions,
                        expression: a!localVariables(
                          local!subId: tointeger(
                            fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid']
                          ),
                          local!rowStatus: a!defaultValue(
                            fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus'],
                            "Pending Review"
                          ),
                          local!candFullName: trim(
                            fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{982a52bb-60c8-49fa-aab0-0823b7fc4ada}firstname'] & " " & fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{17478f83-b149-4bbb-970e-02c8c6047dbd}lastname']
                          ),
                          local!isConflict: contains(
                            local!conflictApplicantIds,
                            tointeger(
                              fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{73367717-0277-4e60-b639-c993ea3d8c9b}applicantid']
                            )
                          ),
                          local!posIdx: index(
                            wherecontains(
                              {
                                tointeger(
                                  fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{1ed79085-c181-4099-8b7b-b7a3b42ffcd7}positionid']
                                )
                              },
                              tointeger(
                                index(
                                  local!allPositions,
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
                                  {}
                                )
                              )
                            ),
                            1,
                            0
                          ),
                          local!matchedPos: if(local!posIdx > 0, local!allPositions[local!posIdx], null),
                          local!isSelectedRow: tointeger(local!selectedSubmissionId) = local!subId,
                          local!isCheckedForBatch: contains(
                            tointeger(local!selectedSubmissionIdsForBatch),
                            local!subId
                          ),
                          a!gridRowLayout(
                            id: local!subId,
                            contents: if(
                              a!isNullOrEmpty(local!selectedSubmission),
                              {
                                a!checkboxField(
                                  labelPosition: "COLLAPSED",
                                  choiceLabels: { "" },
                                  choiceValues: { local!subId },
                                  value: if(local!isCheckedForBatch, { local!subId }, {}),
                                  saveInto: if(
                                    local!isCheckedForBatch,
                                    a!save(local!selectedSubmissionIdsForBatch, difference(tointeger(local!selectedSubmissionIdsForBatch), { local!subId })),
                                    a!save(local!selectedSubmissionIdsForBatch, append(tointeger(local!selectedSubmissionIdsForBatch), local!subId))
                                  )
                                ),
                                a!richTextDisplayField(
                                  value: a!richTextItem(
                                    text: "#" & local!subId,
                                    style: "STRONG",
                                    link: a!dynamicLink(
                                      saveInto: {
                                        a!save(local!selectedSubmissionId, local!subId),
                                        a!save(local!detailStatus, local!rowStatus),
                                        a!save(local!detailPmaComment, a!defaultValue(index(local!matchedPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments', null), "")),
                                        a!save(local!activeDocView, "RESUME"),
                                        a!save(local!showFullPositionInPane, true)
                                      }
                                    )
                                  )
                                ),
                                a!richTextDisplayField(
                                  value: {
                                    a!richTextItem(
                                      text: local!candFullName,
                                      style: "STRONG",
                                      link: a!dynamicLink(
                                        saveInto: {
                                          a!save(local!selectedSubmissionId, local!subId),
                                          a!save(local!detailStatus, local!rowStatus),
                                          a!save(local!detailPmaComment, a!defaultValue(index(local!matchedPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments', null), "")),
                                          a!save(local!activeDocView, "RESUME"),
                                          a!save(local!showFullPositionInPane, true)
                                        }
                                      )
                                    ),
                                    if(
                                      local!isConflict,
                                      {
                                        char(10),
                                        a!richTextIcon(icon: "exclamation-triangle", color: "NEGATIVE"),
                                        " ",
                                        a!richTextItem(text: "Multi-role conflict", size: "SMALL", color: "NEGATIVE", style: "STRONG")
                                      },
                                      {}
                                    )
                                  }
                                ),
                                a!textField(
                                  value: fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{c7171a07-b73a-4545-be99-b9d5e546a09c}jobtitle'],
                                  readOnly: true
                                ),
                                a!textField(
                                  value: a!defaultValue(index(local!matchedPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce', null), "—") & " • " & a!defaultValue(index(local!matchedPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit', null), "—"),
                                  readOnly: true
                                ),
                                a!tagField(
                                  tags: a!tagItem(
                                    text: local!rowStatus,
                                    backgroundColor: if(
                                      local!rowStatus = "Selected",
                                      "ACCENT",
                                      if(
                                        local!rowStatus = "Rejected",
                                        "NEGATIVE",
                                        if(
                                          contains({ "Under Consideration", "Recommended for Hire" }, local!rowStatus),
                                          "ACCENT",
                                          "SECONDARY"
                                        )
                                      )
                                    )
                                  )
                                ),
                                a!buttonArrayLayout(
                                  buttons: {
                                    a!buttonWidget(
                                      label: if(local!rowStatus = "Selected", "Selected", "Select Candidate"),
                                      size: "SMALL",
                                      style: "SOLID",
                                      color: "ACCENT",
                                      disabled: local!rowStatus = "Selected",
                                      saveInto: a!writeRecords(
                                        records: a!update(
                                          data: fv!item,
                                          index: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus',
                                          value: "Selected"
                                        ),
                                        onSuccess: a!save(
                                          local!statusBanner,
                                          "PMA Final Selection: '" & local!candFullName & "' selected for '" & fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{c7171a07-b73a-4545-be99-b9d5e546a09c}jobtitle'] & "'."
                                        )
                                      )
                                    )
                                  }
                                )
                              },
                              {
                                a!checkboxField(
                                  labelPosition: "COLLAPSED",
                                  choiceLabels: { "" },
                                  choiceValues: { local!subId },
                                  value: if(local!isCheckedForBatch, { local!subId }, {}),
                                  saveInto: if(
                                    local!isCheckedForBatch,
                                    a!save(local!selectedSubmissionIdsForBatch, difference(tointeger(local!selectedSubmissionIdsForBatch), { local!subId })),
                                    a!save(local!selectedSubmissionIdsForBatch, append(tointeger(local!selectedSubmissionIdsForBatch), local!subId))
                                  )
                                ),
                                a!richTextDisplayField(
                                  value: {
                                    if(local!isSelectedRow, a!richTextIcon(icon: "arrow-right", color: "ACCENT"), {}),
                                    if(local!isSelectedRow, " ", ""),
                                    a!richTextItem(
                                      text: "#" & local!subId & " • " & local!candFullName,
                                      style: "STRONG",
                                      color: if(local!isSelectedRow, "ACCENT", "STANDARD"),
                                      link: a!dynamicLink(
                                        saveInto: {
                                          a!save(local!selectedSubmissionId, local!subId),
                                          a!save(local!detailStatus, local!rowStatus),
                                          a!save(local!detailPmaComment, a!defaultValue(index(local!matchedPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments', null), "")),
                                          a!save(local!activeDocView, "RESUME"),
                                          a!save(local!showFullPositionInPane, true)
                                        }
                                      )
                                    ),
                                    char(10),
                                    a!richTextItem(
                                      text: fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{c7171a07-b73a-4545-be99-b9d5e546a09c}jobtitle'],
                                      size: "SMALL",
                                      color: "SECONDARY"
                                    )
                                  }
                                ),
                                a!tagField(
                                  tags: a!tagItem(
                                    text: local!rowStatus,
                                    backgroundColor: if(
                                      local!rowStatus = "Selected",
                                      "ACCENT",
                                      if(
                                        local!rowStatus = "Rejected",
                                        "NEGATIVE",
                                        if(
                                          contains({ "Under Consideration", "Recommended for Hire" }, local!rowStatus),
                                          "ACCENT",
                                          "SECONDARY"
                                        )
                                      )
                                    )
                                  )
                                )
                              }
                            )
                          )
                        )
                      )
                    )
                  }
                ),
                /* RIGHT DETAIL PANE */
                if(
                  a!isNullOrEmpty(local!selectedSubmission),
                  {},
                  a!columnLayout(
                    contents: a!localVariables(
                      local!selPosIdx: index(
                        wherecontains(
                          {
                            tointeger(
                              local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{1ed79085-c181-4099-8b7b-b7a3b42ffcd7}positionid']
                            )
                          },
                          tointeger(index(local!allPositions, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid', {}))
                        ),
                        1,
                        0
                      ),
                      local!selPos: if(local!selPosIdx > 0, local!allPositions[local!selPosIdx], null),
                      local!selFullName: trim(
                        local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{982a52bb-60c8-49fa-aab0-0823b7fc4ada}firstname'] & " " & local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{17478f83-b149-4bbb-970e-02c8c6047dbd}lastname']
                      ),
                      local!selResumeId: local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{3a65946f-e5be-4ee4-8660-7513b2e9a1dd}resumeid'],
                      local!selCoverId: local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{9e318cb4-b639-4c6d-85ee-fbe26716e463}coverletterid'],
                      local!prevSub: if(local!selectedQueueIdx > 1, local!filteredSubmissions[local!selectedQueueIdx - 1], null),
                      local!nextSub: if(local!selectedQueueIdx < length(local!filteredSubmissions), local!filteredSubmissions[local!selectedQueueIdx + 1], null),
                      a!cardLayout(
                        contents: {
                          a!cardLayout(
                            contents: {
                              a!columnsLayout(
                                alignVertical: "MIDDLE",
                                columns: {
                                  a!columnLayout(
                                    contents: {
                                      a!richTextDisplayField(
                                        value: {
                                          a!richTextItem(text: local!selFullName, size: "MEDIUM", style: "STRONG"),
                                          "  ",
                                          a!richTextItem(
                                            text: "(" & local!selectedQueueIdx & " of " & length(local!filteredSubmissions) & ")",
                                            size: "SMALL",
                                            color: "SECONDARY"
                                          ),
                                          char(10),
                                          a!richTextItem(
                                            text: "Applying for: " & local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{c7171a07-b73a-4545-be99-b9d5e546a09c}jobtitle'],
                                            style: "EMPHASIS"
                                          )
                                        }
                                      )
                                    }
                                  ),
                                  a!columnLayout(
                                    width: "MEDIUM",
                                    contents: {
                                      a!buttonArrayLayout(
                                        align: "END",
                                        buttons: {
                                          a!buttonWidget(
                                            label: "Prev",
                                            icon: "chevron-left",
                                            size: "SMALL",
                                            style: "OUTLINE",
                                            disabled: a!isNullOrEmpty(local!prevSub),
                                            saveInto: {
                                              a!save(local!selectedSubmissionId, tointeger(local!prevSub['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid'])),
                                              a!save(local!detailStatus, a!defaultValue(local!prevSub['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus'], "Pending Review")),
                                              a!save(local!activeDocView, "RESUME")
                                            }
                                          ),
                                          a!buttonWidget(
                                            label: "Next",
                                            icon: "chevron-right",
                                            iconPosition: "END",
                                            size: "SMALL",
                                            style: "OUTLINE",
                                            disabled: a!isNullOrEmpty(local!nextSub),
                                            saveInto: {
                                              a!save(local!selectedSubmissionId, tointeger(local!nextSub['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid'])),
                                              a!save(local!detailStatus, a!defaultValue(local!nextSub['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus'], "Pending Review")),
                                              a!save(local!activeDocView, "RESUME")
                                            }
                                          ),
                                          a!buttonWidget(
                                            label: "Close",
                                            icon: "times",
                                            size: "SMALL",
                                            style: "OUTLINE",
                                            saveInto: a!save(local!selectedSubmissionId, null)
                                          )
                                        }
                                      )
                                    }
                                  )
                                }
                              )
                            },
                            style: "ACCENT",
                            padding: "STANDARD",
                            marginBelow: "STANDARD"
                          ),
                          a!columnsLayout(
                            columns: {
                              a!columnLayout(
                                contents: {
                                  a!sectionLayout(
                                    label: "Position & Taskforce Details",
                                    contents: {
                                      a!textField(
                                        label: "Taskforce",
                                        value: a!defaultValue(index(local!selPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce', null), "—"),
                                        readOnly: true
                                      ),
                                      a!textField(
                                        label: "Unit",
                                        value: a!defaultValue(index(local!selPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit', null), "—"),
                                        readOnly: true
                                      ),
                                      a!textField(
                                        label: "Position Status",
                                        value: a!defaultValue(index(local!selPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status', null), "—"),
                                        readOnly: true
                                      ),
                                      a!textField(
                                        label: "Submission ID",
                                        value: "#" & local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid'],
                                        readOnly: true
                                      )
                                    }
                                  )
                                }
                              ),
                              a!columnLayout(
                                contents: {
                                  a!sectionLayout(
                                    label: "PMA Final Authority Decision & Comments",
                                    contents: {
                                      a!dropdownField(
                                        label: "Final Selection Stage",
                                        choiceLabels: {
                                          "Pending Review",
                                          "Under Consideration",
                                          "Recommended for Hire",
                                          "Selected",
                                          "Rejected"
                                        },
                                        choiceValues: {
                                          "Pending Review",
                                          "Under Consideration",
                                          "Recommended for Hire",
                                          "Selected",
                                          "Rejected"
                                        },
                                        value: local!detailStatus,
                                        saveInto: local!detailStatus
                                      ),
                                      a!paragraphField(
                                        label: "Taskforce Notes (Read-Only)",
                                        value: a!defaultValue(index(local!selPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments', null), "—"),
                                        readOnly: true
                                      ),
                                      a!paragraphField(
                                        label: "PMA Governance Comments",
                                        placeholder: "Enter final selection rationale, conflict resolution notes, or position guidance...",
                                        value: local!detailPmaComment,
                                        saveInto: local!detailPmaComment
                                      ),
                                      a!buttonArrayLayout(
                                        buttons: {
                                          a!buttonWidget(
                                            label: "Save PMA Decision",
                                            style: "SOLID",
                                            color: "ACCENT",
                                            size: "SMALL",
                                            saveInto: a!writeRecords(
                                              records: a!update(
                                                data: local!selectedSubmission,
                                                index: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus',
                                                value: local!detailStatus
                                              ),
                                              onSuccess: a!save(
                                                local!statusBanner,
                                                "PMA Decision Saved: '" & local!selFullName & "' updated to '" & local!detailStatus & "'."
                                              )
                                            )
                                          ),
                                          a!buttonWidget(
                                            label: "Save PMA Comment",
                                            style: "OUTLINE",
                                            size: "SMALL",
                                            disabled: a!isNullOrEmpty(local!selPos),
                                            saveInto: a!writeRecords(
                                              records: a!update(
                                                data: local!selPos,
                                                index: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments',
                                                value: local!detailPmaComment
                                              ),
                                              onSuccess: a!save(
                                                local!statusBanner,
                                                "Saved PMA comment on position #" & tointeger(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid']) & "."
                                              )
                                            )
                                          )
                                        }
                                      )
                                    }
                                  )
                                }
                              )
                            }
                          ),
                          a!sectionLayout(
                            label: "Applicant Contact & Academic Profile",
                            contents: {
                              a!columnsLayout(
                                columns: {
                                  a!columnLayout(
                                    contents: {
                                      a!textField(
                                        label: "Email",
                                        value: a!defaultValue(index(local!selectedApplicantProfile, 'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{8a382ad8-abab-48fc-aa1e-597c1b9505a4}email', null), "—"),
                                        readOnly: true
                                      ),
                                      a!textField(
                                        label: "Phone Number",
                                        value: a!defaultValue(index(local!selectedApplicantProfile, 'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{a2b36da0-fd91-41d4-87fb-439cd76164b8}phonenumber', null), "—"),
                                        readOnly: true
                                      ),
                                      a!textField(
                                        label: "University / College",
                                        value: a!defaultValue(index(local!selectedApplicantProfile, 'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{04da25d4-110e-49dc-9fba-7aed8c8807b2}university', null), "—"),
                                        readOnly: true
                                      )
                                    }
                                  ),
                                  a!columnLayout(
                                    contents: {
                                      a!textField(
                                        label: "Degree Level",
                                        value: a!defaultValue(index(local!selectedApplicantProfile, 'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{e7963cda-079f-4607-89f9-d286c52cbc32}degreelevel', null), "—"),
                                        readOnly: true
                                      ),
                                      a!textField(
                                        label: "Year in Program & Major",
                                        value: a!defaultValue(index(local!selectedApplicantProfile, 'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{665787e2-4ea9-46f8-ae20-08d54c21fa5a}yearinprogram', null), "—") & " • " & a!defaultValue(index(local!selectedApplicantProfile, 'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{961b97db-a886-42d7-bd78-b56d54aced54}major', null), "—"),
                                        readOnly: true
                                      ),
                                      a!textField(
                                        label: "Expected Graduation",
                                        value: if(
                                          a!isNullOrEmpty(index(local!selectedApplicantProfile, 'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{1c02c69e-ff35-4f0e-b49b-e9b7799b0410}graduationdate', null)),
                                          "—",
                                          text(index(local!selectedApplicantProfile, 'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{1c02c69e-ff35-4f0e-b49b-e9b7799b0410}graduationdate', null), "mmm d, yyyy")
                                        ),
                                        readOnly: true
                                      )
                                    }
                                  )
                                }
                              )
                            }
                          ),
                          /* Cross-Application Visibility Table */
                          if(
                            length(local!candidateOtherApplications) <= 1,
                            {},
                            a!sectionLayout(
                              label: "All Applications by This Candidate (" & length(local!candidateOtherApplications) & ")",
                              contents: {
                                a!gridField(
                                  data: local!candidateOtherApplications,
                                  columns: {
                                    a!gridColumn(
                                      label: "Sub #",
                                      value: "#" & fv!row['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{05a8be3c-b1e8-42bb-b84c-3ae3213ba04b}submissionid'],
                                      width: "NARROW"
                                    ),
                                    a!gridColumn(
                                      label: "Position Applied",
                                      value: fv!row['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{c7171a07-b73a-4545-be99-b9d5e546a09c}jobtitle']
                                    ),
                                    a!gridColumn(
                                      label: "Taskforce / Unit",
                                      value: a!localVariables(
                                        local!oIdx: index(
                                          wherecontains(
                                            { tointeger(fv!row['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{1ed79085-c181-4099-8b7b-b7a3b42ffcd7}positionid']) },
                                            tointeger(index(local!allPositions, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid', {}))
                                          ),
                                          1,
                                          0
                                        ),
                                        local!oPos: if(local!oIdx > 0, local!allPositions[local!oIdx], null),
                                        a!defaultValue(index(local!oPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce', null), "—") & " • " & a!defaultValue(index(local!oPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit', null), "—")
                                      )
                                    ),
                                    a!gridColumn(
                                      label: "Current Stage",
                                      value: a!tagField(
                                        tags: a!tagItem(
                                          text: a!defaultValue(fv!row['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus'], "Pending Review"),
                                          backgroundColor: if(
                                            fv!row['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus'] = "Selected",
                                            "ACCENT",
                                            "SECONDARY"
                                          )
                                        )
                                      )
                                    )
                                  }
                                )
                              }
                            )
                          ),
                          /* Submitted Attachments Viewer */
                          a!sectionLayout(
                            label: "Submitted Attachments",
                            contents: {
                              a!columnsLayout(
                                alignVertical: "MIDDLE",
                                columns: {
                                  a!columnLayout(
                                    contents: {
                                      a!richTextDisplayField(
                                        value: {
                                          if(
                                            a!isNullOrEmpty(local!selResumeId),
                                            {},
                                            {
                                              a!richTextIcon(icon: "download", color: "ACCENT"),
                                              " ",
                                              a!richTextItem(
                                                text: "Download Resume",
                                                style: "STRONG",
                                                link: a!documentDownloadLink(document: todocument(local!selResumeId))
                                              )
                                            }
                                          ),
                                          if(
                                            and(not(a!isNullOrEmpty(local!selResumeId)), not(a!isNullOrEmpty(local!selCoverId))),
                                            "   |   ",
                                            ""
                                          ),
                                          if(
                                            a!isNullOrEmpty(local!selCoverId),
                                            {},
                                            {
                                              a!richTextIcon(icon: "download", color: "ACCENT"),
                                              " ",
                                              a!richTextItem(
                                                text: "Download Cover Letter",
                                                style: "STRONG",
                                                link: a!documentDownloadLink(document: todocument(local!selCoverId))
                                              )
                                            }
                                          )
                                        }
                                      )
                                    }
                                  ),
                                  a!columnLayout(
                                    width: "MEDIUM",
                                    contents: {
                                      a!buttonArrayLayout(
                                        align: "END",
                                        buttons: {
                                          a!buttonWidget(
                                            label: "VIEW RESUME",
                                            icon: "file-pdf-o",
                                            size: "SMALL",
                                            style: if(local!activeDocView = "RESUME", "SOLID", "OUTLINE"),
                                            disabled: a!isNullOrEmpty(local!selResumeId),
                                            saveInto: a!save(local!activeDocView, "RESUME")
                                          ),
                                          a!buttonWidget(
                                            label: "VIEW COVER LETTER",
                                            icon: "file-text-o",
                                            size: "SMALL",
                                            style: if(local!activeDocView = "COVER", "SOLID", "OUTLINE"),
                                            disabled: a!isNullOrEmpty(local!selCoverId),
                                            saveInto: a!save(local!activeDocView, "COVER")
                                          )
                                        }
                                      )
                                    }
                                  )
                                }
                              ),
                              if(
                                local!activeDocView = "RESUME",
                                if(
                                  a!isNullOrEmpty(local!selResumeId),
                                  a!richTextDisplayField(value: a!richTextItem(text: "No resume file attached.", color: "SECONDARY")),
                                  a!documentViewerField(labelPosition: "COLLAPSED", document: todocument(local!selResumeId), height: "TALL")
                                ),
                                if(
                                  a!isNullOrEmpty(local!selCoverId),
                                  a!richTextDisplayField(value: a!richTextItem(text: "No cover letter file attached.", color: "SECONDARY")),
                                  a!documentViewerField(labelPosition: "COLLAPSED", document: todocument(local!selCoverId), height: "TALL")
                                )
                              )
                            }
                          ),
                          /* Bottom Full Position Specification Inside Detail Pane */
                          a!sectionLayout(
                            label: "Full Position Specification & Comments",
                            contents: {
                              a!buttonArrayLayout(
                                buttons: {
                                  a!buttonWidget(
                                    label: if(local!showFullPositionInPane, "Hide Full Position Details", "Show Full Position Details"),
                                    icon: if(local!showFullPositionInPane, "chevron-up", "chevron-down"),
                                    size: "SMALL",
                                    style: "OUTLINE",
                                    disabled: a!isNullOrEmpty(local!selPos),
                                    saveInto: a!save(local!showFullPositionInPane, not(local!showFullPositionInPane))
                                  )
                                }
                              ),
                              if(
                                or(not(local!showFullPositionInPane), a!isNullOrEmpty(local!selPos)),
                                {},
                                {
                                  a!textField(
                                    label: "Location, Preferred Level & Deadline",
                                    value: a!defaultValue(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation'], "—") & " • " & a!defaultValue(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel'], "All Levels") & " • " & if(a!isNullOrEmpty(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline']), "Open Until Filled", text(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline'], "mmm d, yyyy")),
                                    readOnly: true
                                  ),
                                  a!paragraphField(
                                    label: "About the Unit",
                                    value: a!defaultValue(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription'], "—"),
                                    readOnly: true
                                  ),
                                  a!paragraphField(
                                    label: "Description of Intern Project",
                                    value: a!defaultValue(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription'], "—"),
                                    readOnly: true
                                  ),
                                  a!paragraphField(
                                    label: "Required Skills",
                                    value: a!defaultValue(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills'], "—"),
                                    readOnly: true
                                  )
                                }
                              )
                            }
                          )
                        },
                        padding: "STANDARD",
                        showBorder: true,
                        shape: "ROUNDED"
                      )
                    )
                  )
                )
              }
            )
          },
          padding: "MORE",
          showBorder: true,
          shape: "ROUNDED"
        ),
        /* ==============================================================
        TAB 2: PMA POSITION GOVERNANCE (VIEW, EDIT, APPROVE, CLOSE/REOPEN)
        ============================================================== */
        a!cardLayout(
          contents: {
            a!richTextDisplayField(
              value: {
                a!richTextItem(
                  text: "Taskforce Internship Position Requests & PMA Governance",
                  size: "MEDIUM",
                  style: "STRONG"
                ),
                char(10),
                a!richTextItem(
                  text: "Inspect full position specifications, review or add comments, edit role details, approve requisitions to publish on the Careers Portal, or close/reopen positions.",
                  size: "SMALL",
                  color: "SECONDARY"
                )
              }
            ),
            a!gridField(
              data: local!allPositions,
              emptyGridMessage: "No internship position requests found.",
              columns: {
                a!gridColumn(
                  label: "ID",
                  value: "#" & fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid'],
                  width: "NARROW"
                ),
                a!gridColumn(
                  label: "Job Title",
                  value: a!richTextDisplayField(
                    value: a!richTextItem(
                      text: fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'],
                      style: "STRONG",
                      link: a!dynamicLink(
                        saveInto: {
                          a!save(local!inspectedPositionId, tointeger(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid'])),
                          a!save(local!isEditingPosition, false)
                        }
                      )
                    )
                  )
                ),
                a!gridColumn(
                  label: "Taskforce / Unit",
                  value: fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce'] & " • " & fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit']
                ),
                a!gridColumn(
                  label: "Level & Location",
                  value: a!defaultValue(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel'], "All Levels") & " • " & a!defaultValue(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation'], "—")
                ),
                a!gridColumn(
                  label: "Comments (TF / PMA)",
                  value: "TF: " & a!defaultValue(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments'], "—") & " | PMA: " & a!defaultValue(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments'], "—")
                ),
                a!gridColumn(
                  label: "Status",
                  value: a!tagField(
                    tags: a!tagItem(
                      text: a!defaultValue(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'], "Pending PMA Approval"),
                      backgroundColor: if(
                        fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'] = "Rejected",
                        "NEGATIVE",
                        if(
                          fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'] = "Closed",
                          "SECONDARY",
                          "ACCENT"
                        )
                      )
                    )
                  )
                ),
                a!gridColumn(
                  label: "PMA Governance Actions",
                  value: a!buttonArrayLayout(
                    buttons: {
                      a!buttonWidget(
                        label: "View / Edit",
                        size: "SMALL",
                        style: "OUTLINE",
                        saveInto: {
                          a!save(local!inspectedPositionId, tointeger(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid'])),
                          a!save(local!isEditingPosition, true),
                          a!save(local!editJobTitle, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle']),
                          a!save(local!editTaskforce, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce']),
                          a!save(local!editUnit, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit']),
                          a!save(local!editLevel, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel']),
                          a!save(local!editLocation, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation']),
                          a!save(local!editDeadline, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline']),
                          a!save(local!editUnitDesc, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription']),
                          a!save(local!editProjectDesc, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription']),
                          a!save(local!editSkills, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills']),
                          a!save(local!editPmaComments, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments'])
                        }
                      ),
                      a!buttonWidget(
                        label: if(
                          contains({ "Active", "Approved" }, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status']),
                          "Approved",
                          "Approve"
                        ),
                        size: "SMALL",
                        style: "SOLID",
                        color: "ACCENT",
                        disabled: contains({ "Active", "Approved", "Closed" }, fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status']),
                        saveInto: a!startProcess(
                          processModel: cons!HRP_PM_CREATE_POSITION_FOLDER,
                          processParameters: {
                            position: fv!row
                          },
                          onSuccess: a!save(
                            local!statusBanner,
                            "Approved & Activated '" & fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'] & "' — folder provisioned and live on Careers Portal."
                          )
                        )
                      ),
                      a!buttonWidget(
                        label: if(
                          fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'] = "Closed",
                          "Reopen Position",
                          "Close Position"
                        ),
                        size: "SMALL",
                        style: if(
                          fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'] = "Closed",
                          "OUTLINE",
                          "SOLID"
                        ),
                        color: "ACCENT",
                        disabled: contains(
                          { "Pending PMA Approval", "Rejected" },
                          fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status']
                        ),
                        saveInto: a!localVariables(
                          local!isReopening: fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'] = "Closed",
                          local!needsFolder: a!isNullOrEmpty(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{900adaaa-7da0-4dab-968a-d2b5cce17a18}folderid']),
                          if(
                            and(local!isReopening, local!needsFolder),
                            a!startProcess(
                              processModel: cons!HRP_PM_CREATE_POSITION_FOLDER,
                              processParameters: {
                                position: fv!row
                              },
                              onSuccess: a!save(
                                local!statusBanner,
                                "Reopened position '" & fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'] & "' and provisioned its folder."
                              )
                            ),
                            a!writeRecords(
                              records: a!update(
                                data: fv!row,
                                index: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status',
                                value: if(local!isReopening, "Active", "Closed")
                              ),
                              onSuccess: a!save(
                                local!statusBanner,
                                if(local!isReopening, "Reopened", "Closed") & " position '" & fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'] & "'."
                              )
                            )
                          )
                        )
                      ),
                      a!buttonWidget(
                        label: "Reject",
                        size: "SMALL",
                        style: "OUTLINE",
                        color: "NEGATIVE",
                        disabled: fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'] = "Rejected",
                        saveInto: a!writeRecords(
                          records: a!update(
                            data: fv!row,
                            index: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status',
                            value: "Rejected"
                          ),
                          onSuccess: a!save(
                            local!statusBanner,
                            "Rejected position request '" & fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'] & "'."
                          )
                        )
                      )
                    }
                  )
                )
              }
            ),
            /* Full Position Specification, Comments & Inline Edit / Close / Reopen Panel */
            if(
              a!isNullOrEmpty(local!inspectedPosition),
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
                              a!richTextItem(
                                text: "Position Details & PMA Governance: #" & local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid'] & " — " & local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'],
                                size: "MEDIUM",
                                style: "STRONG"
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
                                label: if(local!isEditingPosition, "View Read-Only", "Edit Position Details"),
                                size: "SMALL",
                                style: "OUTLINE",
                                saveInto: {
                                  a!save(local!isEditingPosition, not(local!isEditingPosition)),
                                  a!save(local!editJobTitle, local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle']),
                                  a!save(local!editTaskforce, local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce']),
                                  a!save(local!editUnit, local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit']),
                                  a!save(local!editLevel, local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel']),
                                  a!save(local!editLocation, local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation']),
                                  a!save(local!editDeadline, local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline']),
                                  a!save(local!editUnitDesc, local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription']),
                                  a!save(local!editProjectDesc, local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription']),
                                  a!save(local!editSkills, local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills']),
                                  a!save(local!editPmaComments, local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments'])
                                }
                              ),
                              a!buttonWidget(
                                label: if(
                                  local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'] = "Closed",
                                  "Reopen Position",
                                  "Close Position"
                                ),
                                size: "SMALL",
                                style: if(
                                  local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'] = "Closed",
                                  "OUTLINE",
                                  "SOLID"
                                ),
                                color: "ACCENT",
                                disabled: contains(
                                  { "Pending PMA Approval", "Rejected" },
                                  local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status']
                                ),
                                saveInto: a!localVariables(
                                  local!isDetailReopening: local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'] = "Closed",
                                  local!detailNeedsFolder: a!isNullOrEmpty(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{900adaaa-7da0-4dab-968a-d2b5cce17a18}folderid']),
                                  if(
                                    and(local!isDetailReopening, local!detailNeedsFolder),
                                    a!startProcess(
                                      processModel: cons!HRP_PM_CREATE_POSITION_FOLDER,
                                      processParameters: {
                                        position: local!inspectedPosition
                                      },
                                      onSuccess: {
                                        a!save(
                                          local!statusBanner,
                                          "Reopened position '" & local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'] & "' and provisioned its folder."
                                        ),
                                        a!save(local!isEditingPosition, false)
                                      }
                                    ),
                                    a!writeRecords(
                                      records: a!update(
                                        data: local!inspectedPosition,
                                        index: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status',
                                        value: if(local!isDetailReopening, "Active", "Closed")
                                      ),
                                      onSuccess: {
                                        a!save(
                                          local!statusBanner,
                                          if(local!isDetailReopening, "Reopened", "Closed") & " position '" & local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'] & "'."
                                        ),
                                        a!save(local!isEditingPosition, false)
                                      }
                                    )
                                  )
                                )
                              ),
                              a!buttonWidget(
                                label: "Close Panel",
                                icon: "times",
                                size: "SMALL",
                                style: "OUTLINE",
                                saveInto: {
                                  a!save(local!inspectedPositionId, null),
                                  a!save(local!isEditingPosition, false)
                                }
                              )
                            }
                          )
                        }
                      )
                    }
                  ),
                  if(
                    local!isEditingPosition,
                    {
                      a!columnsLayout(
                        columns: {
                          a!columnLayout(
                            contents: {
                              a!textField(label: "Job Title", value: local!editJobTitle, saveInto: local!editJobTitle, required: true),
                              a!textField(label: "Taskforce", value: local!editTaskforce, saveInto: local!editTaskforce, required: true),
                              a!textField(label: "Unit", value: local!editUnit, saveInto: local!editUnit, required: true)
                            }
                          ),
                          a!columnLayout(
                            contents: {
                              a!dropdownField(
                                label: "Preferred Intern Level",
                                choiceLabels: { "Undergraduate", "Graduate", "PhD" },
                                choiceValues: { "Undergraduate", "Graduate", "PhD" },
                                value: local!editLevel,
                                saveInto: local!editLevel
                              ),
                              a!textField(label: "Work Location", value: local!editLocation, saveInto: local!editLocation),
                              a!dateField(label: "Application Deadline", value: local!editDeadline, saveInto: local!editDeadline)
                            }
                          )
                        }
                      ),
                      a!paragraphField(label: "About the Unit", value: local!editUnitDesc, saveInto: local!editUnitDesc),
                      a!paragraphField(label: "Description of Intern Project", value: local!editProjectDesc, saveInto: local!editProjectDesc),
                      a!paragraphField(label: "Required Skills", value: local!editSkills, saveInto: local!editSkills),
                      a!paragraphField(label: "PMA Governance Comments", value: local!editPmaComments, saveInto: local!editPmaComments),
                      a!buttonArrayLayout(
                        buttons: {
                          a!buttonWidget(
                            label: "Save Position Changes",
                            style: "SOLID",
                            color: "ACCENT",
                            size: "SMALL",
                            saveInto: a!writeRecords(
                              records: a!update(
                                data: local!inspectedPosition,
                                index: {
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle',
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce',
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit',
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel',
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation',
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline',
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription',
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription',
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills',
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments'
                                },
                                value: {
                                  local!editJobTitle,
                                  local!editTaskforce,
                                  local!editUnit,
                                  local!editLevel,
                                  local!editLocation,
                                  local!editDeadline,
                                  local!editUnitDesc,
                                  local!editProjectDesc,
                                  local!editSkills,
                                  local!editPmaComments
                                }
                              ),
                              onSuccess: {
                                a!save(local!statusBanner, "Saved updates to position '" & local!editJobTitle & "'."),
                                a!save(local!isEditingPosition, false)
                              }
                            )
                          )
                        }
                      )
                    },
                    {
                      a!textField(
                        label: "Taskforce, Unit, Level & Location",
                        value: a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce'], "—") & " • " & a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit'], "—") & " • " & a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel'], "All Levels") & " • " & a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation'], "—"),
                        readOnly: true
                      ),
                      a!paragraphField(
                        label: "About the Unit",
                        value: a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription'], "—"),
                        readOnly: true
                      ),
                      a!paragraphField(
                        label: "Description of Intern Project",
                        value: a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription'], "—"),
                        readOnly: true
                      ),
                      a!paragraphField(
                        label: "Required Skills",
                        value: a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills'], "—"),
                        readOnly: true
                      ),
                      a!paragraphField(
                        label: "Taskforce Notes & PMA Comments",
                        value: "Taskforce Notes: " & a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments'], "—") & char(10) & "PMA Comments: " & a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments'], "—"),
                        readOnly: true
                      )
                    }
                  )
                },
                style: "NONE",
                padding: "STANDARD",
                showBorder: true,
                shape: "ROUNDED",
                marginAbove: "STANDARD"
              )
            )
          },
          padding: "MORE",
          showBorder: true,
          shape: "ROUNDED"
        )
      )
    }
  )
)
