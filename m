Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229218;
	b=vrdQ34Uv4oCeGOIWZ9MevWKRsilZIiSL8ov6Q7Z88fwr9exCCgh77rmfOFcjfn/5TWL/
	 LetMMfTHBGHBiNqLbxnFKgVo6s5qnfleRrkUaBKmA6wsOXw1bq/2XY+yl+gkhQu/kwg4S
	 CvGVuNMzTciHmgyCxYEAJmB5m6iOo5nC8kju9idQQFzPGwhgoCbw9euVghTICpU7mW0nm
	 It8zlaPEy1ZDfjqkcW9SVibKjjAbTIIYF6mhTaD8x4Jmlo4M5K9JepuT/LhfeuoAkNd0M
	 kPPnz+ejfcuzSpF6y/zXA/orZwycnwMl5W62kdDKsMK+EipbSXWgDGz5zYfNZ1FY/7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229218;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h5ffQKqkr6+foJERdlkmREuPUqf3AmLB5dSbHRIZUmQ=;
	b=NePx2wjrfm775ryfGA8jgLSjJ0t168K3ngJJY11dwJ0luF2NYZIDD51iSvrhDwwBPrCs
	 uJWytix46JYl9wBss72VXXNOjBz6aOhv3tKVG6lPDJq0EU3z02+eyERoHd7v91eeqMDST
	 AUof4ctqxUXI3X59SHuvXND9cH4G6iXKckuuyQubGT64PmEvv2oxesHuE+CFsgLm+9yOv
	 gH2ei8jgW4a0NTi0IXfS5HrH9R+d//nmFMzxiWxC1I23Z3wnNXvcufuu69GJm1VS8fEZA
	 QWgnFmvGn7ibh/btpgd5TY/ZTsGLlcaCx9Q7Od3WqDiEGOtoZNnqlnot5cOY5zbUlWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=Z1vohn9I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB7F606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 16:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=Z1vohn9I
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERIHs858677;
	Wed, 2 Dec 2026 08:33:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=h5ffQKqkr
	6+foJERdlkmREuPUqf3AmLB5dSbHRIZUmQ=; b=Z1vohn9IhgHeQI+g6x2X10oo6
	BIti3fg79wYs7c5/EkkJ1eRGyHzn84XKFbSxtmUvyCyaWEGEcz+3CaV8EqESNAXN
	cYSxkDjg2IUaNwEB6ujIiJk2DNVEQJLKb9glN5yVs+tUt9m9L35X16W/fBGgDQ3P
	RIDlMlnmmZveglAn40H++tFnLjt0ugaMSSzM2JOz7HzAou7q/XZemMNcRsqjPqny
	YHqJ247wE+MOS0QOZY99icXVUbB9Ww8s2AQ2gWLzE1N+hobOYTNMaf6XbPcnafGX
	9mzN8vXMocLHWtY5fo8BE8zTGYLBEeLS79DYEbOQbkAaoY1Mu5w6Gb/xyKXHA==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020083.outbound.protection.outlook.com [52.101.193.83])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u457amh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 08:33:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iZOgcQkqHCz3b6C60a/x/WaqpfO9fVEWSXm3K4HyPEPZDip+8IetOEGDi+1gZLbqJ9KmBKyM9qe11aV0FIokZtxp4pbM6bGxOroY43gqJWYqsIFaUXZm8fe9yiA6NlPT8bcR4JTIMxOLJcjwhHTke0XnQBVZK3Zjl+vfrej4JxLggXi1rA9i9mfu4SzgKQ99ElqNdUyFNRgOy4LJWRiD0jj5ZtUqqgnK9+qKbq4fG1/yiCDud1R+scjHbzksjqacoslF2lgK9+MZZPosL9SKxEG5ms84a9NVPZh12qq1Ua3CnDXvUrdyejJe/IeR7QuDh0Af+kDMPch5+sWL4g27qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h5ffQKqkr6+foJERdlkmREuPUqf3AmLB5dSbHRIZUmQ=;
 b=gPDT5As1wX7DhhdSSCOtNV5eMzFryigNkpfRBIEtzGD2hLDtpn8NfY4CaypmvJKfc+iTuZETUFYZnMzRRQeAGjig1NDz6nvSCXp9z+XRKHnIwJs7I5meVOTsUkFYhnZd2yILzOh10nLUCSegIlGB1WaettgMG8bEPEUS5rAjAycDFOdXSiEjlSy5PiAnzHYvkROjR0yqpDSu3W8kkRJNJKR6pXScidPJHz/HVPeVvfEtE+G3FioW+60YiMBwLYShb2pwqA8fWAhFqdO9a+/2KPMRWg3r3MvLCWQUM1G4Z+IvhjKmo+x6CdqjELQ6Iio5UDC1r4DGPjmOLXXvTaJv0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by SA2PR11MB5067.namprd11.prod.outlook.com (2603:10b6:806:111::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:33:18 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:33:18 +0000
From: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, Bogdan Codres <Bogdan.Codres@windriver.com>,
        Ionut Nechita <ionut.nechita@windriver.com>, ionut_n2001@yahoo.com
Subject: [PATCH RFC 0/1] NFSv4.0: Fix a state manager deadlock with OPEN_CONFIRM
Date: Wed,  2 Dec 2026 18:32:50 +0200
Message-ID: <20261202163251.24019-1-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.55.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR01CA0044.eurprd01.prod.exchangelabs.com
 (2603:10a6:803::48) To SJ2PR11MB7546.namprd11.prod.outlook.com
 (2603:10b6:a03:4cc::8)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB7546:EE_|SA2PR11MB5067:EE_
X-MS-Office365-Filtering-Correlation-Id: 44cb7c8b-6281-4743-64e3-08df5091f834
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|52116014|1800799024|23010399003|376014|11063799006|6133799003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	7kApNt9b/pZBq8PIfCckX0xsW1T+CpmBJHfjISdEoE5RMFDePYJQ7HFjGzON1dCV4T0431IJvGX14IHbyS0qn64lEmAbH6DxKHYFVABc62JLpDR01jhk9LKmKC9mhn5SWvIvEGkDA3O3zoYUKkvcjuy13UtJB0RsD/cnZeUCBn/5DMuYISXPXluscgY00SRD40fTpnMZE9/LvBZmjlDTRHnidR0Tn+tElMHQB4Zmghf0I9L5o6wA8w7tKKQdWG9aG+1CsrU1R14ZZkRj0x+hVVHUaWySN54Sw5Tp2w/aHHf14fgJPbdTYWK/5GO6O72rwK+zcNJ9XeFRUlSTMi/gwT/gjS7Uz5bYWx+GE3TsfaPEZWc3/azriM5xke6LqgxkBH87AQ1a08oofc9iRUh5J3mwgfS6A+uxkQ4lGhL9bOq2rIJ7mAfKrA8gOidkD/Ed0CIhAdUnpWP4HD+2HCy6ciKhNakiUhbBao+IfJEoKo+YWxKXbOh2mZkmjuEzRs06mZeC04Bdud6oxgbWKSbEw1X8JWqTsf5PRv8mBt92rx3xHk31P0UcYtRAk1XtOlnJpThMJDpTgXDZ3/LUSWz56k3nokL3CIrqqvCfuugpapEOP85im7jXTRB65fm3UThzUVDjUzCZrD/RRLJEdk4I66nuWSr+24d8HPo/+rgOCEH7apZiuVG3LqiQa63IrASwl0hWm7aLjhYd7WqPJto2RpWYAUHqxUbeeOz9qXOEzZE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(1800799024)(23010399003)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?x83GnTl2tWiDPQA0R93jo2n58w7C0On1tlZ8PM74a1aoMSZPf4AKmZtAtkSj?=
 =?us-ascii?Q?BBKd+f544QcXRH177JbSUHpnFe7qC5B/RHE7Dse3XqLtyzx/pi4glyHnmTi9?=
 =?us-ascii?Q?M3uKm8TlIv1xTEQlgAmLD6Y7OBduSkQ9gdh3vlJyqXvLsSgaKvlnfNuyjds+?=
 =?us-ascii?Q?xH+PTcrV+xiZSryqAjBayEnRhLZvlbPSq4hdzeibB8cgNPQKqa4o6Vc9vuwr?=
 =?us-ascii?Q?O3vbGNhjyKiJtVdrRevwmGCHuCPQ7iwPHp9RlKZNXko7LUA2Af1WZzg+So7c?=
 =?us-ascii?Q?Iys5uQVNKvbrulbJ4KnsJQ54r2QnLqAnr/CT/XI2kxoaogpWtn0wdH9XTXMr?=
 =?us-ascii?Q?V2WSFMehNd4Yux1DbBOznDbrodqtUdqANoEtYfWkwndVDTITXBnV6CtuQYpF?=
 =?us-ascii?Q?rc/mN73xMUsbNmDwTzEJ54TRsS6XPRcTRLvT7OYNmNMQiRPXaZhTSqtBhBKc?=
 =?us-ascii?Q?vmCRaIsCwqZrzPyQH1Y1TyH6+5F24mxL8YCSIRVvPyKAy3lrhJOG+6cfsmEc?=
 =?us-ascii?Q?sEPHX1CcJrWjKOZg9XVlnCKXqT0xR+VFwLKwz+tS+RRKdaK1YKf6Ydk7y2ke?=
 =?us-ascii?Q?vryldnZPu4Qmnl1perBO/e5zBB1B57fmd4glr46XVUtf/r8SFXin+woR4fqm?=
 =?us-ascii?Q?Unmw3w72UwLUv+PXRuhm8UZ9JYkg1CDg7rnxoJI1DHJ0TvLAgcU2IUrjlGIC?=
 =?us-ascii?Q?Hg34xfUiWuEllPljJMIFzfJ5JJU3jviTREwrbl/d7+3+Gfd8H836mPpUmOeR?=
 =?us-ascii?Q?nDIiVhxnGwMVYKMIFFurM0leWNMOjR20IlEv5OzmZcaSPtdroSs5lqpqGo76?=
 =?us-ascii?Q?tHT0Al0pL7QManV8ooM5T+NBiULU353arGt7Km9WjISeAp2duOwUjFLn0fjN?=
 =?us-ascii?Q?0PP1yjNnJpA4W6KbGWUGKOf/ijPGWK4RcJGcs6AABidlkQPuyqifq2aaBbCb?=
 =?us-ascii?Q?fm99ykMMCPb2Zmss4fRVd6xE5Bgwznz0+U9T68izvx6yXekgm63xf6CnJH+B?=
 =?us-ascii?Q?tS/uKe7bcN54pwCVlYUcqB3v/dC07qmjCi/sp8YLSPFmuWElrIod0HTrJ0Av?=
 =?us-ascii?Q?NBRbfJ2sivdG1zC1WOGvnVbXPQlkIR9E7UD0wWTdvp6FusgHKAtUw3+IQ4pV?=
 =?us-ascii?Q?Y1kjg8uyDHcjy4m5sEVVypNlxTwtjlkJGibQMBB8lSLPSEu0M5GGZDZP2G/9?=
 =?us-ascii?Q?wHns/uCOaxVvsyUkXmaQCmS4tGE9o+aVD/p1J4l0d/9m0EBf7lyw/5avZ2eY?=
 =?us-ascii?Q?RRSPr8zpl3SiFY5lqWMn2eOgeOGykPsaPgLI7IbDP31uOJmovcamRsZ0sxx0?=
 =?us-ascii?Q?qr9pIpU6a92wZCzX3LJJCruAynNIvil58FGW5xuWBziU2D1EMGm0yIHfPXS/?=
 =?us-ascii?Q?1V4hBxtdB9Mz4wwufI710buHyRd5gAUtuY1eubJVe4pBPt+8rVC0tJewV5f5?=
 =?us-ascii?Q?yDlkTKY39nBpC8DvXbWtXHN/2cKaq5RivHiOhfwpXmkJWSFTv4AnBFeuN8Is?=
 =?us-ascii?Q?0Ne0rijAK8ojv7KhzbDWFR/wLrOSQOhDzs7GrVECKp7q/e4crYMny1ucdgCo?=
 =?us-ascii?Q?bxJ642Y+lIYh/ydR31u19S/Lg2yl3rFuSS86XLXsJvKdjXjWwKS4Z4uE1581?=
 =?us-ascii?Q?nwKyqeksrfQ3fRdP5gAC8t4RBbGk8XFp8Jnm5Mff7awPnFEV+Xpde+GwQYwT?=
 =?us-ascii?Q?Nmckx3PPc/rWkBIyUpw8K+yzf8c3G65o/PrSLKP2vEtcExdUCP3k3rwa9KjD?=
 =?us-ascii?Q?ZBotMvwg3l37i0Go2RlZgCN76dXulu4=3D?=
X-Exchange-RoutingPolicyChecked:
	LfPcR/pPdLy6eBEVbvSbNA8SJ5mewEiT72ZaY+a1TdhZYUb+AinG1HDgPxm4zYDMkRE2esjCoXDx6l4W7Z+U2976TCvyxPdLHCknKS7TDkii/29E4oEEPUg9FYyjDLDK1zpUYKqhVNr40ib0UuJlWlvBywF31sKSyC4YMtOJzayrr6P/v4pPXEYmLmuF/zOQ3ZNlJmI4mUOhcxqOQJxCJcWfOLgZFiMD3EuKUaTA0SdpHeEYfKq914Mq35DNu2JhT+pcDKAvnJTo8fX2ImPhxL4cCZ0hjf7kkHEi6c74XGJhuYWXc8uCc8G5OxczrXmU4r1rhExtwRWZgU/P/CnFIQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44cb7c8b-6281-4743-64e3-08df5091f834
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:33:17.9880
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z75gt/zJVshZGuDnoPtEoAI7yuUYsjOLBAwwd1LTCEtwnN79KnN5T1zjpCx/lH0z0Na73atlXgDF1amPda/helmFUA03MlfQt/XSYMKfm8c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5067
X-Proofpoint-GUID: C1Ug--E1QX1fgmVaOjWvdBopTF_Cmb1D
X-Proofpoint-ORIG-GUID: C1Ug--E1QX1fgmVaOjWvdBopTF_Cmb1D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX2MOvK9GCYfcM
 8JLmh4j/NeCrVayAUoyk4T389SFi5HMVNPCB6T7Z2pEnyjFT9qTgvl8wgGBgCAwQ1+lZzvOgXUz
 8tjCC5BqBDT/M8DPRYLdHqqM6J/5dAi+CjJW3Ty0I32H5grQ4Cho
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b10485c cx=c_pps
 a=Z408G3IxvFbrXbiWnw16Dg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=kaIprhFLHL0iA2b2o10A:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX4gU68ysmLH1l
 9yh/0YtrLiBRGG3cc0pBqsNApF+/KshfD7Wi0goM5f2hlX7MVd+Eps/w7lnJCfT0mldRdj1G0vb
 5hvHKOHPcxMSMjOpx2GmnGFrmFHnz2A+Bj6+W/+wY4TIqOfs6CHR3mDs9dKPW4kMBV4uBNiEI+T
 4wkT5iPrziOwfNgzei8/fROJ/84hZiqsRs9M5IG9Yerid61JVdT4XGWxXMAnY60HFHQLNr4MY3/
 Q9+hLBrmclSxx560yKMrKoI1wtpkHkpvswTMQluit6uXLgDhK2/TokBehr33Wlv2Vr6WQiikyqx
 GtIwjCFm7uYzLRwa4P4LHUXRXOhtk5Pmxo1d7Y+HO93Ev7bazmgdVM0w165IfCA03+IqMkMgIU2
 csbsfBumR2BaFm8DBdhXpedQeG8C0uNijciqeb7l1i/MDpmDAt852yRu+W0GxhIk2WYAthOLulr
 76jDlUbWPyfRp4mzdeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020065

From: Ionut Nechita <ionut.nechita@windriver.com>

This RFC fixes a deadlock in the NFSv4.0 client between the state
manager and an OPEN_CONFIRM that is waiting for a slot. When it
happens, every RPC of the nfs_client stops and every mount of that
server hangs. In practice only a reboot recovered the nodes.

We hit it repeatedly on NFSv4.0 mounts of a NetApp ONTAP server: 17
episodes of NFS4ERR_BAD_SEQID errors in 22 days on four nodes, 16 of
them ended in a hang. The deadlock itself is proven for two of them:
one by a vmcore, one by a packet capture and the kernel stacks taken
during the hang. The other hangs show the same hung-task reports, but
there is no data that shows their cause.

How it starts (server side, from a packet capture and the client's
nfs4_xdr_status tracepoint):

  An OPEN_DOWNGRADE got NFS4ERR_DELAY. The client advanced the
  open-owner seqid, as RFC 7530 section 9.1.7 requires (DELAY is not
  in the list of errors that leave the seqid unchanged), and the retry
  got NFS4ERR_BAD_SEQID. The server evidently did not consume the
  seqid on DELAY. From then on every CLOSE of a file opened under the
  old owner fails with BAD_SEQID, and each failure makes
  nfs4_reset_state_owner() switch to a new open-owner name: about
  1,000 owners on one mount in 15 minutes. I/O keeps flowing during
  this phase. After about 17,000 owner names on the four mounts the
  server started to set OPEN4_RESULT_CONFIRM on every OPEN of a new
  owner (it never did before), and 3 seconds later the client stopped.

Why the client stops (from the vmcore, details in the patch):

  The OPEN_CONFIRM holds the open-owner seqid and sleeps on the slot
  table that the state manager drained for NOGRACE recovery. The
  recovery OPEN of the state manager waits for that seqid in
  nfs_wait_on_sequence(), so it is never sent and the manager never
  ends the drain. The other prepare functions (open, close, lock,
  locku) release the seqid when they have to sleep for a slot;
  OPEN_CONFIRM does not. All waiters are TASK_KILLABLE, so hung_task
  only reports the writeback waiters behind them.

  The drain covers the whole nfs_client, so per-mount actions do not
  help. "umount -f" on other mounts of the same server only moved
  their tasks from the writeback wait to the next RPC (a GETATTR),
  which waited on the same drained slot table.

The server behaviour is a separate problem; we have no server-side
logs for it yet. But a misbehaving server should cost the client a
recovery, not a reboot, and the deadlock only needs an OPEN_CONFIRM in
flight when the state manager starts draining, which any v4.0 server
that uses OPEN_CONFIRM can produce.

The patch makes OPEN_CONFIRM always privileged. I chose this over
releasing the seqid while it sleeps, because that would let another
OPEN of the still unconfirmed owner overtake the OPEN_CONFIRM (RFC 7530
section 16.18.5).

Testing: compile-tested only (next-20261202, x86_64, W=1). The analysis
was done on a 6.12.57 client; the code involved is unchanged since
then. I do not have a reproducer yet. It would need a v4.0 server that
returns OPEN4_RESULT_CONFIRM while the client runs state recovery, for
example nfsd changed to always ask for confirmation, plus an injected
BAD_SEQID or a forced lease expiry. Suggestions for an easier way are
welcome.

Questions:

1. Is a privileged OPEN_CONFIRM acceptable during the other drains
   (nfs4_establish_lease(), nfs4_try_migration(), expired delegations)?
   be05c860d79b added the slot sequence to OPEN_CONFIRM so that it is
   not sent while the transport is plugged. The recovery OPENs are
   already privileged in the same situation. Should it be privileged
   only during state recovery instead?

2. If the OPEN reply carries no valid attributes, _nfs4_proc_open()
   calls nfs4_proc_getattr() while it still holds the seqid, and that
   GETATTR can hang on a drained slot table the same way. It is rare
   for CLAIM_NULL opens. Worth a separate fix?


Ionut Nechita (1):
  NFSv4.0: Fix a state manager deadlock with OPEN_CONFIRM

 fs/nfs/nfs4proc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)


base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.55.0

