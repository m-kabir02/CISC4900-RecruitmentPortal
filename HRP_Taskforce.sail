a!localVariables(
  local!selectedTab: 1,
  local!selectedTaskforceFilter: "ALL",
  local!selectedStatusFilter: "ALL",
  local!selectedDegreeFilter: "ALL",
  local!selectedYearFilter: "ALL",
  local!searchCandidate: "",
  local!onlyConflictsFilter: false,
  local!statusBanner: "",
  /* Multi-Candidate Batch Selection State */
  local!selectedSubmissionIdsForBatch: {},
  local!batchTargetStatus: "Under Consideration",
  /* Master-Detail Selection State */
  local!selectedSubmissionId: null,
  local!detailStatus: "Pending Review",
  local!detailTaskforceComment: "",
  local!activeDocView: "RESUME",
  local!showFullPositionInPane: true,
  /* Position Inspector Selection State (Tab 2 Read-Only Full Position Specs) */
  local!inspectedPositionId: null,
  /* New Position Requisition Form State */
  local!newPos: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request'(
    'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation': "255 Greenwich Street, New York, NY",
    'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status': "Pending PMA Approval"
  ),
  /* 1. Unfiltered Taskforce Dropdown Options */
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
  /* 2. Query Taskforce Positions (Full Position Details + Audit & Comments) */
  local!positions: a!refreshVariable(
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
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'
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
  /* Unfiltered Positions Lookup for Cross-Application Visibility & Full Detail Pane */
  local!allPositionsLookup: a!refreshVariable(
    value: a!queryRecordType(
      recordType: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request',
      fields: {
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments',
        'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'
      },
      pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 500)
    ).data,
    refreshAlways: true
  ),
  /* 3. Database Aggregation Query for KPI Cards */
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
              local!positions,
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
  local!pendingReviewCount: a!localVariables(
    local!idx: index(
      wherecontains(
        { "Pending Review" },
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
  /* 5. Database-Filtered Candidate Query (Explicitly Selecting All Fields) */
  local!rawFilteredSubmissions: a!refreshVariable(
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
                    local!positions,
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
              local!selectedDegreeFilter = "ALL",
              null,
              a!queryFilter(
                field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.relationships.{4e7821e0-0436-40f2-bbf2-0416e88afb7c}applicantProfile.fields.{e7963cda-079f-4607-89f9-d286c52cbc32}degreelevel',
                operator: "=",
                value: local!selectedDegreeFilter
              )
            ),
            if(
              local!selectedYearFilter = "ALL",
              null,
              a!queryFilter(
                field: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.relationships.{4e7821e0-0436-40f2-bbf2-0416e88afb7c}applicantProfile.fields.{665787e2-4ea9-46f8-ae20-08d54c21fa5a}yearinprogram',
                operator: "=",
                value: local!selectedYearFilter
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
    local!rawFilteredSubmissions,
    index(
      local!rawFilteredSubmissions,
      where(
        a!forEach_26r10(
          items: local!rawFilteredSubmissions,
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
  /* Selected Submissions for Batch Status Update */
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
  /* Inspected Position for Tab 2 Read-Only Full Spec View */
  local!inspectedPositionIdx: if(
    a!isNullOrEmpty(local!inspectedPositionId),
    0,
    index(
      wherecontains(
        { tointeger(local!inspectedPositionId) },
        tointeger(
          index(
            local!positions,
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
    local!positions[local!inspectedPositionIdx],
    null
  ),
  /* Query Full Applicant Profile When Selected (Null-Safe on applicantid) */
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
              'recordType!{33149aa7-8eb0-4d8b-87ae-65759c290f42}HRP Applicant Profile.fields.{1c02c69e-ff35-4f0e-b49b-e9b7799b0410}graduationdate'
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
  /* Query All Applications by Selected Candidate Across Agency (Null-Safe) */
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
                      text: "Taskforce Hiring Manager Workspace",
                      size: "LARGE",
                      style: "STRONG"
                    ),
                    char(10),
                    a!richTextItem(
                      text: "Review unit applicants, leave review notes, batch-update candidate stages, and inspect full position specs (PMA holds final selection & position edit/close authority).",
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
                    a!save(local!inspectedPositionId, null)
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
      /* Cross-Taskforce Conflict Banner */
      if(
        local!conflictCount = 0,
        {},
        a!cardLayout(
          contents: {
            a!richTextDisplayField(
              value: {
                a!richTextIcon(icon: "exclamation-triangle", color: "NEGATIVE"),
                " ",
                a!richTextItem(
                  text: "Multi-Role Conflict Alert: ",
                  style: "STRONG",
                  color: "NEGATIVE"
                ),
                a!richTextItem(
                  text: local!conflictCount & " application(s) involve candidates in active consideration across 2+ positions. PMA holds final selection authority.",
                  style: "STRONG"
                )
              }
            )
          },
          style: "WARN",
          shape: "ROUNDED",
          padding: "STANDARD",
          marginBelow: "STANDARD"
        )
      ),
      /* Clickable KPI Cards */
      a!columnsLayout(
        columns: {
          a!columnLayout(
            contents: {
              a!cardLayout(
                contents: {
                  a!richTextDisplayField(
                    value: {
                      a!richTextItem(text: "NEEDS REVIEW", size: "SMALL", color: "SECONDARY", style: "STRONG"),
                      char(10),
                      a!richTextIcon(icon: "inbox", color: "ACCENT"),
                      " ",
                      a!richTextItem(text: tostring(local!pendingReviewCount), size: "LARGE", style: "STRONG", color: "ACCENT")
                    }
                  )
                },
                link: a!dynamicLink(
                  saveInto: {
                    a!save(local!selectedTab, 1),
                    a!save(local!selectedStatusFilter, "Pending Review"),
                    a!save(local!onlyConflictsFilter, false),
                    a!save(local!selectedSubmissionId, null)
                  }
                ),
                style: if(and(local!selectedTab = 1, local!selectedStatusFilter = "Pending Review"), "INFO", "NONE"),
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
                style: if(and(local!selectedTab = 1, local!selectedStatusFilter = "Under Consideration", not(local!onlyConflictsFilter)), "INFO", "NONE"),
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
                      a!richTextItem(text: "RECOMMENDED TO PMA", size: "SMALL", color: "SECONDARY", style: "STRONG"),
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
                      a!richTextItem(text: "PMA SELECTED", size: "SMALL", color: "SECONDARY", style: "STRONG"),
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
          )
        },
        marginBelow: "STANDARD"
      ),
      /* Workspace Navigation Tabs */
      a!buttonArrayLayout(
        buttons: {
          a!buttonWidget(
            label: "Reviewer Dashboard (" & length(local!filteredSubmissions) & ")",
            style: if(local!selectedTab = 1, "SOLID", "OUTLINE"),
            saveInto: {
              a!save(local!selectedTab, 1),
              a!save(local!selectedStatusFilter, "ALL"),
              a!save(local!onlyConflictsFilter, false),
              a!save(local!selectedSubmissionId, null)
            }
          ),
          a!buttonWidget(
            label: "Taskforce Positions (" & length(local!positions) & ")",
            style: if(local!selectedTab = 2, "SOLID", "OUTLINE"),
            saveInto: a!save(local!selectedTab, 2)
          ),
          a!buttonWidget(
            label: "+ Request Position",
            style: if(local!selectedTab = 3, "SOLID", "OUTLINE"),
            saveInto: a!save(local!selectedTab, 3)
          )
        },
        marginBelow: "STANDARD"
      ),
      choose(
        local!selectedTab,
        /* ==============================================================
        TAB 1: SPLIT-SCREEN MASTER-DETAIL CANDIDATE REVIEW + BATCH UPDATE
        ============================================================== */
        a!cardLayout(
          contents: {
            /* Enterprise Quick Filter Presets & Reset */
            a!buttonArrayLayout(
              buttons: {
                a!buttonWidget(
                  label: "Needs Action (" & local!pendingReviewCount & ")",
                  size: "SMALL",
                  style: if(local!selectedStatusFilter = "Pending Review", "SOLID", "OUTLINE"),
                  saveInto: {
                    a!save(local!selectedStatusFilter, "Pending Review"),
                    a!save(local!onlyConflictsFilter, false),
                    a!save(local!selectedSubmissionId, null)
                  }
                ),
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
                  label: "Conflicts Only (" & local!conflictCount & ")",
                  size: "SMALL",
                  style: if(local!onlyConflictsFilter, "SOLID", "OUTLINE"),
                  saveInto: {
                    a!save(local!selectedStatusFilter, "ALL"),
                    a!save(local!onlyConflictsFilter, true),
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
                    a!save(local!selectedDegreeFilter, "ALL"),
                    a!save(local!selectedYearFilter, "ALL"),
                    a!save(local!searchCandidate, ""),
                    a!save(local!onlyConflictsFilter, false),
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
                        "Pending Review",
                        "Under Consideration",
                        "Recommended for Hire",
                        "Selected",
                        "Rejected"
                      },
                      choiceValues: {
                        "ALL",
                        "Pending Review",
                        "Under Consideration",
                        "Recommended for Hire",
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
                    a!dropdownField(
                      label: "Filter By Degree Level",
                      choiceLabels: { "ALL", "Undergraduate", "Graduate", "PhD" },
                      choiceValues: { "ALL", "Undergraduate", "Graduate", "PhD" },
                      value: local!selectedDegreeFilter,
                      saveInto: {
                        a!save(local!selectedDegreeFilter, save!value),
                        a!save(local!selectedSubmissionId, null)
                      }
                    )
                  }
                ),
                a!columnLayout(
                  contents: {
                    a!dropdownField(
                      label: "Filter By Year in Program",
                      choiceLabels: {
                        "ALL",
                        "Freshman",
                        "Sophomore",
                        "Junior",
                        "Senior",
                        "Master Year 1",
                        "Master Year 2"
                      },
                      choiceValues: {
                        "ALL",
                        "Freshman",
                        "Sophomore",
                        "Junior",
                        "Senior",
                        "Master Year 1",
                        "Master Year 2"
                      },
                      value: local!selectedYearFilter,
                      saveInto: {
                        a!save(local!selectedYearFilter, save!value),
                        a!save(local!selectedSubmissionId, null)
                      }
                    )
                  }
                ),
                a!columnLayout(
                  contents: {
                    a!textField(
                      label: "Search Applicants",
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
            /* Batch Selection Toolbar */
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
                              text: length(local!selectedSubmissionIdsForBatch) & " candidate(s) selected for batch stage update",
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
                            "Pending Review",
                            "Under Consideration",
                            "Recommended for Hire",
                            "Rejected"
                          },
                          choiceValues: {
                            "Pending Review",
                            "Under Consideration",
                            "Recommended for Hire",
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
                              label: "Apply Batch Status",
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
                      emptyGridMessage: "No application submissions match the current filter criteria.",
                      columnConfigs: if(
                        a!isNullOrEmpty(local!selectedSubmission),
                        {
                          a!gridLayoutColumnConfig(width: "ICON"),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 1),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 2),
                          a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: 1)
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
                          a!gridLayoutHeaderCell(label: "Applicant Name (Click to Review)"),
                          a!gridLayoutHeaderCell(label: "Position"),
                          a!gridLayoutHeaderCell(label: "Taskforce / Unit"),
                          a!gridLayoutHeaderCell(label: "Status"),
                          a!gridLayoutHeaderCell(label: "Attachments"),
                          a!gridLayoutHeaderCell(label: "Quick Save")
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
                                  local!allPositionsLookup,
                                  'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
                                  {}
                                )
                              )
                            ),
                            1,
                            0
                          ),
                          local!matchedPos: if(local!posIdx > 0, local!allPositionsLookup[local!posIdx], null),
                          local!isSelectedRow: tointeger(local!selectedSubmissionId) = local!subId,
                          local!isPmaLocked: local!rowStatus = "Selected",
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
                                  disabled: local!isPmaLocked,
                                  saveInto: if(
                                    local!isCheckedForBatch,
                                    a!save(
                                      local!selectedSubmissionIdsForBatch,
                                      difference(tointeger(local!selectedSubmissionIdsForBatch), { local!subId })
                                    ),
                                    a!save(
                                      local!selectedSubmissionIdsForBatch,
                                      append(tointeger(local!selectedSubmissionIdsForBatch), local!subId)
                                    )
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
                                        a!save(local!detailTaskforceComment, a!defaultValue(index(local!matchedPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments', null), "")),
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
                                          a!save(local!detailTaskforceComment, a!defaultValue(index(local!matchedPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments', null), "")),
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
                                        a!richTextItem(
                                          text: "Multi-role conflict — PMA holds final say",
                                          size: "SMALL",
                                          color: "NEGATIVE",
                                          style: "STRONG"
                                        )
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
                                  value: a!defaultValue(
                                    index(
                                      local!matchedPos,
                                      'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce',
                                      null
                                    ),
                                    "—"
                                  ) & " • " & a!defaultValue(
                                    index(
                                      local!matchedPos,
                                      'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit',
                                      null
                                    ),
                                    "—"
                                  ),
                                  readOnly: true
                                ),
                                a!dropdownField(
                                  choiceLabels: if(
                                    local!isPmaLocked,
                                    { "Selected (Finalized by PMA)" },
                                    {
                                      "Pending Review",
                                      "Under Consideration",
                                      "Recommended for Hire",
                                      "Rejected"
                                    }
                                  ),
                                  choiceValues: if(
                                    local!isPmaLocked,
                                    { "Selected" },
                                    {
                                      "Pending Review",
                                      "Under Consideration",
                                      "Recommended for Hire",
                                      "Rejected"
                                    }
                                  ),
                                  value: local!rowStatus,
                                  saveInto: local!rowStatus,
                                  disabled: local!isPmaLocked
                                ),
                                a!richTextDisplayField(
                                  value: {
                                    if(
                                      a!isNullOrEmpty(
                                        fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{3a65946f-e5be-4ee4-8660-7513b2e9a1dd}resumeid']
                                      ),
                                      a!richTextItem(text: "No Resume", color: "SECONDARY"),
                                      a!richTextItem(
                                        text: "Resume",
                                        style: "STRONG",
                                        link: a!documentDownloadLink(
                                          document: todocument(
                                            fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{3a65946f-e5be-4ee4-8660-7513b2e9a1dd}resumeid']
                                          )
                                        )
                                      )
                                    ),
                                    if(
                                      a!isNullOrEmpty(
                                        fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{9e318cb4-b639-4c6d-85ee-fbe26716e463}coverletterid']
                                      ),
                                      { " (No CL)" },
                                      {
                                        " | ",
                                        a!richTextItem(
                                          text: "Cover Letter",
                                          link: a!documentDownloadLink(
                                            document: todocument(
                                              fv!item['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{9e318cb4-b639-4c6d-85ee-fbe26716e463}coverletterid']
                                            )
                                          )
                                        )
                                      }
                                    )
                                  }
                                ),
                                a!buttonArrayLayout(
                                  buttons: {
                                    a!buttonWidget(
                                      label: "Save",
                                      size: "SMALL",
                                      style: "SOLID",
                                      color: "ACCENT",
                                      disabled: local!isPmaLocked,
                                      saveInto: a!writeRecords(
                                        records: a!update(
                                          data: fv!item,
                                          index: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus',
                                          value: local!rowStatus
                                        ),
                                        onSuccess: a!save(
                                          local!statusBanner,
                                          "Updated '" & local!candFullName & "' to '" & local!rowStatus & "'."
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
                                  disabled: local!isPmaLocked,
                                  saveInto: if(
                                    local!isCheckedForBatch,
                                    a!save(
                                      local!selectedSubmissionIdsForBatch,
                                      difference(tointeger(local!selectedSubmissionIdsForBatch), { local!subId })
                                    ),
                                    a!save(
                                      local!selectedSubmissionIdsForBatch,
                                      append(tointeger(local!selectedSubmissionIdsForBatch), local!subId)
                                    )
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
                                          a!save(local!detailTaskforceComment, a!defaultValue(index(local!matchedPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments', null), "")),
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
                                    ),
                                    if(
                                      local!isConflict,
                                      {
                                        char(10),
                                        a!richTextIcon(icon: "exclamation-triangle", color: "NEGATIVE"),
                                        " ",
                                        a!richTextItem(text: "Conflict", size: "SMALL", color: "NEGATIVE", style: "STRONG")
                                      },
                                      {}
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
                          tointeger(
                            index(
                              local!allPositionsLookup,
                              'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid',
                              {}
                            )
                          )
                        ),
                        1,
                        0
                      ),
                      local!selPos: if(local!selPosIdx > 0, local!allPositionsLookup[local!selPosIdx], null),
                      local!selIsConflict: contains(
                        local!conflictApplicantIds,
                        tointeger(
                          local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{73367717-0277-4e60-b639-c993ea3d8c9b}applicantid']
                        )
                      ),
                      local!selFullName: trim(
                        local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{982a52bb-60c8-49fa-aab0-0823b7fc4ada}firstname'] & " " & local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{17478f83-b149-4bbb-970e-02c8c6047dbd}lastname']
                      ),
                      local!selResumeId: local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{3a65946f-e5be-4ee4-8660-7513b2e9a1dd}resumeid'],
                      local!selCoverId: local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{9e318cb4-b639-4c6d-85ee-fbe26716e463}coverletterid'],
                      local!selIsPmaLocked: local!selectedSubmission['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus'] = "Selected",
                      local!prevSub: if(
                        local!selectedQueueIdx > 1,
                        local!filteredSubmissions[local!selectedQueueIdx - 1],
                        null
                      ),
                      local!nextSub: if(
                        local!selectedQueueIdx < length(local!filteredSubmissions),
                        local!filteredSubmissions[local!selectedQueueIdx + 1],
                        null
                      ),
                      a!cardLayout(
                        contents: {
                          /* Header Bar with Prev / Next / Close */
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
                          if(
                            local!selIsConflict,
                            a!cardLayout(
                              contents: {
                                a!richTextDisplayField(
                                  value: {
                                    a!richTextIcon(icon: "exclamation-triangle", color: "NEGATIVE"),
                                    " ",
                                    a!richTextItem(text: "Multi-Role Consideration Alert: ", style: "STRONG", color: "NEGATIVE"),
                                    a!richTextItem(
                                      text: local!selFullName & " is in active consideration for 2+ roles. Mark as 'Recommended for Hire' to escalate to PMA for final decision.",
                                      style: "EMPHASIS"
                                    )
                                  }
                                )
                              },
                              style: "WARN",
                              padding: "STANDARD",
                              marginBelow: "STANDARD"
                            ),
                            {}
                          ),
                          a!columnsLayout(
                            columns: {
                              a!columnLayout(
                                contents: {
                                  a!sectionLayout(
                                    label: "Position Details (Read-Only Spec; PMA Edits/Closes)",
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
                                    label: "Taskforce Review Status & Comments",
                                    contents: {
                                      a!dropdownField(
                                        label: "Review Stage",
                                        choiceLabels: if(
                                          local!selIsPmaLocked,
                                          { "Selected (Finalized by PMA)" },
                                          {
                                            "Pending Review",
                                            "Under Consideration",
                                            "Recommended for Hire",
                                            "Rejected"
                                          }
                                        ),
                                        choiceValues: if(
                                          local!selIsPmaLocked,
                                          { "Selected" },
                                          {
                                            "Pending Review",
                                            "Under Consideration",
                                            "Recommended for Hire",
                                            "Rejected"
                                          }
                                        ),
                                        value: local!detailStatus,
                                        saveInto: local!detailStatus,
                                        disabled: local!selIsPmaLocked
                                      ),
                                      a!paragraphField(
                                        label: "Taskforce Review Comments",
                                        placeholder: "Leave interview notes, candidate fit feedback, or notes for PMA...",
                                        value: local!detailTaskforceComment,
                                        saveInto: local!detailTaskforceComment
                                      ),
                                      a!paragraphField(
                                        label: "PMA Governance Comments (Read-Only)",
                                        value: a!defaultValue(index(local!selPos, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments', null), "—"),
                                        readOnly: true
                                      ),
                                      a!buttonArrayLayout(
                                        buttons: {
                                          a!buttonWidget(
                                            label: if(local!selIsPmaLocked, "Finalized by PMA", "Save Review Status"),
                                            style: "SOLID",
                                            color: "ACCENT",
                                            size: "SMALL",
                                            disabled: local!selIsPmaLocked,
                                            saveInto: a!writeRecords(
                                              records: a!update(
                                                data: local!selectedSubmission,
                                                index: 'recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus',
                                                value: local!detailStatus
                                              ),
                                              onSuccess: a!save(
                                                local!statusBanner,
                                                "Updated " & local!selFullName & " to '" & local!detailStatus & "'."
                                              )
                                            )
                                          ),
                                          a!buttonWidget(
                                            label: "Save Taskforce Comment",
                                            style: "OUTLINE",
                                            size: "SMALL",
                                            disabled: a!isNullOrEmpty(local!selPos),
                                            saveInto: a!writeRecords(
                                              records: a!update(
                                                data: local!selPos,
                                                index: 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments',
                                                value: local!detailTaskforceComment
                                              ),
                                              onSuccess: a!save(
                                                local!statusBanner,
                                                "Saved Taskforce comment for position #" & tointeger(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid']) & "."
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
                          /* Applicant Contact & Academic Profile */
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
                                            tointeger(index(local!allPositionsLookup, 'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid', {}))
                                          ),
                                          1,
                                          0
                                        ),
                                        local!oPos: if(local!oIdx > 0, local!allPositionsLookup[local!oIdx], null),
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
                                            if(
                                              contains({ "Under Consideration", "Recommended for Hire" }, fv!row['recordType!{4b5b22d5-4420-4e41-9ecf-950c3c4265b7}HRP Application Submission.fields.{92751ceb-a277-4a49-99d9-4a74d5e08399}applicationstatus']),
                                              "ACCENT",
                                              "SECONDARY"
                                            )
                                          )
                                        )
                                      )
                                    )
                                  }
                                )
                              }
                            )
                          ),
                          /* Inline Document Viewer & Download Links */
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
                            label: "Full Position Specification & Comments (Read-Only)",
                            contents: {
                              a!buttonArrayLayout(
                                buttons: {
                                  a!buttonWidget(
                                    label: if(
                                      local!showFullPositionInPane,
                                      "Hide Full Position Details",
                                      "Show Full Position Details"
                                    ),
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
                                  ),
                                  a!paragraphField(
                                    label: "Taskforce Notes & PMA Governance Comments",
                                    value: "Taskforce Notes: " & a!defaultValue(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments'], "—") & char(10) & "PMA Comments: " & a!defaultValue(local!selPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments'], "—"),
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
        TAB 2: FULL POSITION DETAILS (READ-ONLY FOR TASKFORCE; PMA EDITS/CLOSES)
        ============================================================== */
        a!cardLayout(
          contents: {
            a!columnsLayout(
              alignVertical: "MIDDLE",
              columns: {
                a!columnLayout(
                  contents: {
                    a!richTextDisplayField(
                      value: {
                        a!richTextItem(text: "Taskforce Internship Position Details", size: "MEDIUM", style: "STRONG"),
                        char(10),
                        a!richTextItem(
                          text: "Full position specifications and comments visible to Taskforce. Position edits and position closures after candidate selection are governed exclusively by PMA.",
                          size: "SMALL",
                          color: "SECONDARY"
                        )
                      }
                    )
                  }
                )
              }
            ),
            a!gridField(
              data: local!positions,
              emptyGridMessage: "No position requests found for the selected Taskforce.",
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
                        saveInto: a!save(
                          local!inspectedPositionId,
                          tointeger(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid'])
                        )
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
                  value: a!defaultValue(
                    fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel'],
                    "All Levels"
                  ) & " • " & a!defaultValue(
                    fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation'],
                    "—"
                  )
                ),
                a!gridColumn(
                  label: "Deadline",
                  value: if(
                    a!isNullOrEmpty(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline']),
                    "Open Until Filled",
                    text(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline'], "mmm d, yyyy")
                  )
                ),
                a!gridColumn(
                  label: "Comments (Taskforce / PMA)",
                  value: "TF: " & a!defaultValue(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments'], "—") & " | PMA: " & a!defaultValue(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments'], "—")
                ),
                a!gridColumn(
                  label: "Status",
                  value: a!tagField(
                    tags: a!tagItem(
                      text: a!defaultValue(
                        fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'],
                        "Pending PMA Approval"
                      ),
                      backgroundColor: if(
                        fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status'] = "Rejected",
                        "NEGATIVE",
                        "ACCENT"
                      )
                    )
                  )
                ),
                a!gridColumn(
                  label: "Full Spec",
                  value: a!buttonArrayLayout(
                    buttons: {
                      a!buttonWidget(
                        label: "View Spec",
                        size: "SMALL",
                        style: "OUTLINE",
                        saveInto: a!save(
                          local!inspectedPositionId,
                          tointeger(fv!row['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{f243a053-c13b-497c-a83c-a2dba6145994}positionid'])
                        )
                      )
                    }
                  )
                )
              }
            ),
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
                                text: "Full Position Specification: " & local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'],
                                size: "MEDIUM",
                                style: "STRONG"
                              ),
                              "  ",
                              a!richTextItem(
                                text: "(Read-Only — Managed by PMA)",
                                size: "SMALL",
                                color: "SECONDARY"
                              )
                            }
                          )
                        }
                      ),
                      a!columnLayout(
                        width: "AUTO",
                        contents: {
                          a!buttonArrayLayout(
                            buttons: {
                              a!buttonWidget(
                                label: "Close Spec",
                                icon: "times",
                                size: "SMALL",
                                style: "OUTLINE",
                                saveInto: a!save(local!inspectedPositionId, null)
                              )
                            }
                          )
                        }
                      )
                    }
                  ),
                  a!textField(
                    label: "Taskforce & Unit",
                    value: local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce'] & " • " & local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit'],
                    readOnly: true
                  ),
                  a!textField(
                    label: "Preferred Level, Location & Deadline",
                    value: a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel'], "All Levels") & " • " & a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation'], "—") & " • " & if(a!isNullOrEmpty(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline']), "Open Until Filled", text(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline'], "mmm d, yyyy")),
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
                    label: "Taskforce Notes & PMA Feedback",
                    value: "Taskforce Notes: " & a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments'], "—") & char(10) & "PMA Feedback: " & a!defaultValue(local!inspectedPosition['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{9bb52652-296d-4993-a27a-20830c3e1271}pmacomments'], "—"),
                    readOnly: true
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
        ),
        /* ==============================================================
        TAB 3: SUBMIT NEW POSITION REQUEST TO PMA
        ============================================================== */
        a!sectionLayout(
          label: "OMB 2026 Summer Internship Program Description",
          contents: {
            a!richTextDisplayField(
              value: a!richTextItem(
                text: "Submitted position requisitions route directly to PMA Administrators for approval, editing, folder provisioning, and post-selection closure.",
                color: "SECONDARY",
                style: "EMPHASIS"
              )
            ),
            a!cardLayout(
              contents: {
                a!columnsLayout(
                  columns: {
                    a!columnLayout(
                      contents: {
                        a!textField(
                          label: "Position / Job Title",
                          placeholder: "e.g., App Dev Intern",
                          value: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'],
                          saveInto: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'],
                          required: true
                        ),
                        a!textField(
                          label: "Taskforce",
                          placeholder: "e.g., Information Systems",
                          value: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce'],
                          saveInto: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{b1332710-e4ea-4e34-9a7e-55a5c7e671ad}taskforce'],
                          required: true
                        ),
                        a!textField(
                          label: "Unit",
                          placeholder: "e.g., Security, Infrastructure, and DevOps",
                          value: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit'],
                          saveInto: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{c7565a3b-67c1-4cf8-bbd5-36691ced62fe}unit'],
                          required: true
                        )
                      }
                    ),
                    a!columnLayout(
                      contents: {
                        a!dropdownField(
                          label: "Preferred Intern Level",
                          placeholder: "--- Select Level ---",
                          choiceLabels: { "Undergraduate", "Graduate", "PhD" },
                          choiceValues: { "Undergraduate", "Graduate", "PhD" },
                          value: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel'],
                          saveInto: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{1e918ec4-cd2e-43b9-a368-61f2778248b8}preferredinternlevel'],
                          required: true
                        ),
                        a!textField(
                          label: "Work Location",
                          value: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation'],
                          saveInto: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation'],
                          required: true
                        ),
                        a!dateField(
                          label: "Application Deadline",
                          value: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline'],
                          saveInto: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d96607df-d9a5-499b-a26d-bd0bf904d8b6}applicationdeadline'],
                          required: true
                        )
                      }
                    )
                  }
                ),
                a!paragraphField(
                  label: "About the Unit",
                  value: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription'],
                  saveInto: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{7bd539f0-045a-4490-b86b-d473f7143990}unitdescription'],
                  required: true
                ),
                a!paragraphField(
                  label: "Description of Intern Project",
                  value: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription'],
                  saveInto: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ecefba2e-962a-4d6b-a0a5-cc88756042fb}projectdescription'],
                  required: true
                ),
                a!paragraphField(
                  label: "Required Skills",
                  value: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills'],
                  saveInto: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{d807d2d4-c56c-40c1-b5f3-6036cec31781}skills'],
                  required: true
                ),
                a!paragraphField(
                  label: "Taskforce Notes for PMA (Optional)",
                  placeholder: "Add justification, cubicle/equipment notes, or priority context for PMA...",
                  value: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments'],
                  saveInto: local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ed586aed-e17d-4353-92e1-25e0db170497}comments']
                ),
                a!buttonLayout(
                  primaryButtons: {
                    a!buttonWidget(
                      label: "Submit to PMA for Approval",
                      style: "SOLID",
                      color: "ACCENT",
                      validate: true,
                      saveInto: a!writeRecords(
                        records: local!newPos,
                        onSuccess: {
                          a!save(
                            local!statusBanner,
                            "Position request '" & local!newPos['recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{af55f501-3dde-4114-98ef-5f76b38d705f}jobtitle'] & "' submitted for PMA approval."
                          ),
                          a!save(
                            local!newPos,
                            'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request'(
                              'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{ff8b0859-074b-49c1-89c9-252b808e90d6}postinglocation': "255 Greenwich Street, New York, NY",
                              'recordType!{8fe85748-bc06-4802-adc3-ae4e606a42d6}HRP Position Request.fields.{2467a0d1-f361-400d-b6ff-241fb7b15308}status': "Pending PMA Approval"
                            )
                          ),
                          a!save(local!selectedTab, 2)
                        }
                      )
                    )
                  }
                )
              },
              padding: "MORE",
              showBorder: true,
              shape: "ROUNDED"
            )
          }
        )
      )
    }
  )
)
