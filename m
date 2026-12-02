Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229216;
	b=0gcPEPx7Eqzfz0PDIjep5vwzeTFKr7wr9WJ9ikI4EeFuir499Hz48jvAHx8XmhZJ+KzI
	 LtetUK0rA7gCKc+rVIC9zs+msmQDlHxZQgLmT35qYFnXwG9o8TAiRp3i+sGvAspOLC4/0
	 8UZqTFdrq8/vCjJ6oaxWEtRtf88qGBhV47ztn6Z/W58gi4OtZXmm5xHoj6ZXKN8Sq5NDU
	 NAVxR4sMNHTlhyoxLDBKO1zr9Y5eV6hkforihsbRHQuHY6oZVWpLIsT8gSmscRv/uMhHH
	 jLZK7kKkrtTXLaxvw8+8mPIkRguMRMPr+lmSRxAFEZb7njEQUq2vRjvdqIaxZ6YNwVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=r58kzetZ2zILKJ2hjumgnSPgwdv55ERyIfeRffSYlIk=;
	b=k92cYg+nTaqOn7FOIZI0pxvDAXWdDiHSOYDZ4TVEMUVx4bo2e2OSwbbjiGZoXObQ0l2D
	 ojm/mo17CYJFJ5oXVMOkUkcqYzxKcoq4HjttwCiypFKAbjhepKQmAAIYa57FOY6gIfHTB
	 hnIZAbvdHuC74KyHURwWTYXHYK8XhMslLJpVhRkmSgzv7qMJdES1bpZmKTczykD/3iIRO
	 B1yaHb0ZtKAGvDES69eKUGgiFzxSDHxbVU9MAS5v1794idto3iDAqab+p8r8b0jTOLMYP
	 xNWFvEYl4e6duCwQR2Xsr4SZJvGDxfEPT7Rbr47gcfXacR9cTVTV/XPuurQ69A0XVbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=O3k88AGB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B54606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 16:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=O3k88AGB
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERIHt858677;
	Wed, 2 Dec 2026 08:33:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=r58kzetZ2zILKJ2hjumgnSPgwdv55ERyIfeRffSYlIk=; b=
	O3k88AGBwvHgWKftpiT5Wf0VU5VirSq8AnWf47fRyV+Htsl9BAJuCrA7Pi8JizHy
	fBgiw2m/eL2m0aMnn/wrbOmPDWKkanozdlToofFqWjsJh6OKcZjgZSNRIRCwAgts
	osBPLUhIEzMgmfB5DjaXKMtoMKk3KakpClGMXVmC2inn105lywdwCzjfaclDPTqP
	a7OsfjXCFUblLoFk3M5neuW7+W9ZBMVypSL4vobb5C/8P2aXmRgSH8y3IuFv2vCn
	B5CLWZ3rNOjDrU6kp29atIa/XlEj6i2gpd4/P7eGChTg1tqUuVWmqiMfMN1lkVLi
	K78J5QDUZX4QQxz5pZ0/wQ==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020083.outbound.protection.outlook.com [52.101.193.83])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u457amh-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 08:33:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aSoUE9qf9p+lvd08bA4peRXgvsKaJmZq02gPXKyooaQsTqFJNkgdotxoTq1xLd240jiQZ3m52JWCnw8jZe3E/BHWGsfp0oLf00FgXPjsDki/N8dQog7ALvJZiO6lg+PQe0mJV/iya4THsU6YKyItHZIt0lD1cf9FDIAMHfPyqLnB91Nb9w8LYFfcMQDXNbCTKTXg9wxzcQZCiDwh2diN0ijh7tPuiNgCLR1myVJyCtIqBV2Fv7LgNKTU7outZz4nFMQ5I2Ixa+NeMa/LnJtso6np6Va5c9KHsN77LIaDxciC/U0KV3DXWofqbm6ac8SS2nylfiYaGzoe0IoS6MChOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r58kzetZ2zILKJ2hjumgnSPgwdv55ERyIfeRffSYlIk=;
 b=IbMYw8uC0K4o0E9XIp1TIjg2zrw3A6idc9lDdDhmNw9vmhAc7/FAbJjTfC3dWTlx+Z3Gx9sGPSjBmiIQItCdO/tmI7WdkuxvOzjnXoS3BuLhGP48dBu5EYu+zhjThtBx4I0lb/iYuHOO8p45EJBTSlqpBc0BShwKC9H7nJ5cttrsVfZ23BQobwFz2paxVs+65Psex1dJzddgnVnNJ7xQraJA5DPWZg464I7k3jfxXpeJlPJALNuYDicuC7gWRVvMBNPBnrSj+3FGutMXoQwYM6i+7LwFAwTqcquhO2yeWdKKNI6BnU8bFiWm9i00o2E7k1+MhbkysitTu7VW3s9rOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by SA2PR11MB5067.namprd11.prod.outlook.com (2603:10b6:806:111::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:33:25 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:33:25 +0000
From: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, Bogdan Codres <Bogdan.Codres@windriver.com>,
        Ionut Nechita <ionut.nechita@windriver.com>, ionut_n2001@yahoo.com
Subject: [PATCH RFC 1/1] NFSv4.0: Fix a state manager deadlock with OPEN_CONFIRM
Date: Wed,  2 Dec 2026 18:32:51 +0200
Message-ID: <20261202163251.24019-2-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202163251.24019-1-ionut.nechita@windriver.com>
References: <20261202163251.24019-1-ionut.nechita@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: ddd4c69a-79cf-4430-03d9-08df5091fc4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|52116014|1800799024|23010399003|376014|5023799004|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	y8pI15hs8v+4HvjcvLWsiUjPyHXez3TNU8KS1ouT31wACYFHaxzerp2xUM+dcra0O/lhebMI+FpE152EVPp/9p21IYwUGCdbVtzU/UqY2IERu8BsKeg7QKYPrxU1310ZIASkSHnk2uJ7MTb6v1ffdONF75fju5PH0JLwzKpSVemqjC9geDB6krajWPEFFSctznicBVeF+ehPVt9bWF1eGp5eR0nemClIfjbr3Y9mzR05N/k45tRxIMBzZeBR5bLFDaczGVOc+ak6Lc9GnvlX21FDQQ5EUK1iZ2WBgq3oEf7a6b3jXve9UToaAjM62ffb1SfzlPeEuOiddLcXA+py62WCs8TbYzcBbp8rVtt2hCZwHdCjptLn4jUKxReAewCbrrmHvrgM5DJ5ZeRnKNUv0rR3zA6HO3arqM1VB0g9dndtaAa24/FluCGpk6J52otKQ0jenSEEGeNIIqpdvF5gtlCr2QqMG0kQxnJuWhF4MmGSK7PmHaL2Oaz3d9U2Ga/Tz+YfzvUQvD+Lf5UIGGomGfKOJIMzvfJos7NBGpiv0mFmA5/oz5Wd4mdml8a2QD1AFz15Mf0ez1bU1Q8Ofju2s+7JhID7334K0Nc0xsusX3tjTPzichEsJnZWSbFqiD/A/A79ekBmwFEIqML5YSmjaJKBB8sFXBrzdmlocWYEi/ln942+9Q7TvPdC2fWdpGbR85CUmHYen6WI+tOSYp3CgNrxp+zk3Rrl5bYHEue0lwo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(1800799024)(23010399003)(376014)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Opg67MyjBHylbmMNM+Xgg2zN0CXjpuvnw8TAVtU7VMBdgMPSiTrCqTWHy4Y0?=
 =?us-ascii?Q?c5qZ0VRYvMezIDrtK6Kp//xGgyWjCiC8ng0EjOrrTFhgNsVapd9L1bWPK4T8?=
 =?us-ascii?Q?009KR/VBCC07hq4Uco3psPm/wTGmoT3cDtghJO3DY40R7gxchqJK4nPw7H6n?=
 =?us-ascii?Q?qe+7JLi0qydVGoW8VuOWZM2+nIPOuFdoYiPzq6CTWBBvejXL7WtlNnGrUEWR?=
 =?us-ascii?Q?QV1iKOYPvY58KXzGZ46E2QlrZ0CV6G3dUu+j9pUp2DRXOwBZQDTQVzBWyEa4?=
 =?us-ascii?Q?0gYJYv7yW5To2PSbqqYKHBBdc0Lir6JBBT3XtCjNnDFGH5QO4b2uvL1610Ko?=
 =?us-ascii?Q?4Gxsl/hy/P59ANW3UOQGdj2pjAt/lFUW7eDY3UAeCePV9YCPX8B1mHW0Q7ze?=
 =?us-ascii?Q?rlAFzAlukP5wDFazOWIMIMGWMya2iZAf80iBIt4E92XpSiE4wP2NhSxGOCuD?=
 =?us-ascii?Q?yLp7d05zENL5J7iRsE1SkK2wKJaL2QqCOx3Pan0vpXeVfs8CX3znADCsgE4k?=
 =?us-ascii?Q?72Tj2l9GVpdEgEdnfg+xaz10Cz7MCmPDF2KgH6b0YMb/42Kbi8DKJkqnKtOU?=
 =?us-ascii?Q?rDkjSj3umKdB+PyOE3uCN5tZ2iOWpPtDNZP2NLsfpR3ZwQBR8JCiTG9Cn8Nw?=
 =?us-ascii?Q?eK4sxqEh6JG1AmdIR12J6K6Z0Ek37Ibr7YksBu65ms//zjWA28ox61aon+s/?=
 =?us-ascii?Q?mACPr+anwtDZb35DvLeK/mpKH89UV0sO61kJDgG680/KNtYh4bVrsTItpUOw?=
 =?us-ascii?Q?iQgN7DtZmOEEZkTPvv4vxZurpL7u9yGdPkNsYa0DdCG3prd4dovXBI2sqN3F?=
 =?us-ascii?Q?R1z/87qZgLE2nAwKEeEqOIEEkrYgast86OBq16Pqv1P/u1cklZ03tPKjV/CZ?=
 =?us-ascii?Q?+nPbZN0tLftmtD+wFsGpqz6KgFky11xcFId8UQIh/sFKqZAvetqIfFPpXHr+?=
 =?us-ascii?Q?d3F3lqhZzi6S58M6GJG1IUeVgnAAbCw2T3/1vSWBzA3SpzXLbSqF1JfcMx10?=
 =?us-ascii?Q?InDzgGvX9Pr37if7Drv9jCZzO7ir65UEMjNex2tLamEbgNdcL2wEm+zeNoxs?=
 =?us-ascii?Q?HWH/7eCQQ/at1w+Co3MN/0AD0BnPatpXj5U/WtVHkU4+2m8JX83mbZTY6DIp?=
 =?us-ascii?Q?V9jSRO0stku9FhsBHNZxDzz/li47lZEi817Lg7xDIvrpUpm+s4eBYNfbTtTP?=
 =?us-ascii?Q?cdv0Gko+x81xJYIjPGBNPYUGORv4hlXObENk+F85fh4u7gMtEhLGpOyBUJZG?=
 =?us-ascii?Q?dHu6rLvZSPezgfDuE6RX3dp3wHU2cfeHr/959nXRmlhgWi4h8mKJawoRFnoH?=
 =?us-ascii?Q?Mj8f+LxakO3A6VOjBHQ/3TuvuKsqrP0mUOiPvGxtZeScynDxTQ7XgclPzlMS?=
 =?us-ascii?Q?Z1+EwQ+pVz9fRzL4eFmy6AeEuJjVazY/If1a/yUCmHiCLI+U9imuz0Lib+T7?=
 =?us-ascii?Q?JetNBs41ueaT54f0nIA6ImWB6OqfOLFw/enRwCM/CPCcFgA1S8xCBbUVqywi?=
 =?us-ascii?Q?f4zGqnKgC7w9d1Q6Pluu0DYt35vy1x6QWNilaxhHV5NGKRpKlrZ3ngxQJ52P?=
 =?us-ascii?Q?0LJCiNELPqXdRwK2BH23XGe90PXZgxljQtYjZp2+TMqwqFqs1S/lAZBmGydn?=
 =?us-ascii?Q?pxgxnUXybHYam14aXty71S+OFgt7uL3/4JkuPwQMpJSVNJo+UMNBt0pNqacf?=
 =?us-ascii?Q?ByQtCO87+7K12sblpkKmp8YinUPoiTMIM5jL5/L/GuRzdIp5vhr4/sCfhDrs?=
 =?us-ascii?Q?6ZZtcfvaCC0utio2h7OaSxetXuHg58Y=3D?=
X-Exchange-RoutingPolicyChecked:
	iHqlbuH2g6E7sSUx0jXXpbjs6G681ZM43NBw9wGF7pvVEuYqc9sBNhbnlwnfz8m2jJiW7THwj6NvmwTVaYP82cNM58xCC6R0izoL6mHcvrMHcdAyujDGnFe5O3yzEWru7nv15SvFCshQykBemaOoRaA/XGZDKYJ+p0MCjl5UGMDk8U7+/Nv7Jo+Zwgu7Msokp4BipagZ2JhiTZFvuZU6mXqZKXeX/julDvIctaBiU7D8++/8Ra/RuRgtMrq35qIVjYbrDiZfPezkwu1jbEpAtmn6MpBL07WU5+9dg0X0qI8bwPHnZkdpam6RCr+Wrl4PfmTnsvt7PjIKYKIT/MU/pw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ddd4c69a-79cf-4430-03d9-08df5091fc4d
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:33:24.8841
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MQBoX6AS8AnSTr3bJ1aSKi3IV2VUDw6QnefjBSYJKVzKqUMndZ1V9bAxVC4jsZdpPnDMKGW2Cso0waw6hd5RmABV/py/ky+CXIHFgNEH4LM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5067
X-Proofpoint-GUID: Rc7v-DUJoZ8Aj2AH50cdxls5wgrKROUf
X-Proofpoint-ORIG-GUID: Rc7v-DUJoZ8Aj2AH50cdxls5wgrKROUf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfXwgYQOBMgpgLc
 D4qg5YYs4EJcO4cgQ9/dYyORY9/sLMGV9oLWD13WaJGFbAu+wv+ghVmjjXK2wsy39SB4OzrqFz6
 l71fQND3tuzPwQ1CX1xhMqtHVrY/wlL8smV4R8rPTGI7KPath80K
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b10485d cx=c_pps
 a=Z408G3IxvFbrXbiWnw16Dg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=VwQbUJbxAAAA:8 a=a2rqgEzcXf9gRqQkyuAA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfXzy+CO46csbfU
 kDWuWT5ghpHe/wv8Rp/Pd2r+SA2GNVWSAo5PHpyiDS4cWZJPAq+/FoJfvYYcM1nL0NIutAbCF0e
 rbY3Mk47j2QXzzVxCFfe2WIyW1aaHOVilTXMaUfyeZ9TpzQj6+qLw4mBmrVFyQQ/SYGLiRxUXJI
 OaQWDZIyE2t6P42wfQpXUg8q3ipZTqLFWMj0kKyXE8/kH0Ik+2k03Ol23lLjJNU79Ny4b0YTGGI
 8gLlpy51rTrC2BT76Xy8lt7A5vYXYLmjL3m5hn85qrcBxdsez5AZtgvN7TlyWIgaCnlfOa+QGVs
 GyY/1fAr8816Zd3pMSGISiZR4lCJhQq8+AcpsfJceMjy9NtDqo1zXZLZKRHHGI5w1WhCv84NFgf
 FU2Wr3GaSlV2eLs2h4OT7VZgg9zFuWtuf/6FCskLx1dRJezro2CEVyJ2+/+2sqKWdKWdA+BdVCY
 /YZhbnhEfCuI9liMjWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020065

From: Ionut Nechita <ionut.nechita@windriver.com>

An OPEN keeps the open-owner seqid at the head of so_seqid.list until
_nfs4_opendata_to_nfs4_state() releases it. When the server answers
with OPEN4_RESULT_CONFIRM, _nfs4_proc_open() sends the OPEN_CONFIRM
inside that window, with the same nfs_seqid (c_arg.seqid ==
o_arg.seqid).

The OPEN_CONFIRM is not privileged for a normal open. If the state
manager has drained the slot table in the meantime (nfs4_do_reclaim()
calls nfs4_begin_drain_session()), nfs4_setup_sequence() puts the
OPEN_CONFIRM to sleep on slot_tbl_waitq while it still holds the
seqid. nfs4_open_prepare(), nfs4_close_prepare(), nfs4_lock_prepare()
and nfs4_locku_prepare() release their seqid in that case;
nfs4_open_confirm_prepare() does not.

The recovery OPEN of the state manager is privileged and does not need
to wait for a slot, but nfs4_open_prepare() first calls
nfs_wait_on_sequence() on the same open-owner and sleeps behind the
OPEN_CONFIRM. The recovery OPEN is never sent, nfs4_run_open_task()
never returns, the state manager never reaches
nfs4_end_drain_session(), and the OPEN_CONFIRM never gets a slot.
Every other RPC of the nfs_client, on every mount of that server,
waits on the drained slot table, and nfs4_wait_clnt_recover() callers
wait for NFS4CLNT_MANAGER_RUNNING to clear. In practice only a reboot
recovers the node. The waiters sleep in TASK_KILLABLE, so the hung
task detector reports only the writeback waiters behind them.

This was seen with NFSv4.0 mounts of a NetApp ONTAP server that started
to set OPEN4_RESULT_CONFIRM after a long series of NFS4ERR_BAD_SEQID
replies (each of which makes the client use a new open-owner name). A
vmcore of a hung client shows:

  nfs_client.cl_state  MANAGER_RUNNING | RECLAIM_NOGRACE
  slot_tbl_state       NFS4_SLOT_TBL_DRAINING, highest_used_slotid
                       NFS4_NO_SLOT (nothing in flight)
  slot_tbl_waitq       39 tasks, one of them nfs4_open_confirm_ops
                       (o_res.rflags 6, sa_privileged 0)
  so_seqid.list        OPEN_CONFIRM, CLOSE, CLOSE, recovery OPEN
  state manager        rpc_wait_bit_killable <- nfs4_run_open_task <-
                       nfs4_open_recover_helper <- nfs4_open_recover <-
                       nfs4_do_open_expired <- nfs40_open_expired <-
                       nfs4_do_reclaim <- nfs4_run_state_manager
  opener               rpc_wait_bit_killable <- _nfs4_proc_open_confirm
                       <- nfs4_do_open <- nfs4_atomic_open

Always send OPEN_CONFIRM as a privileged request. The OPEN it belongs
to has already passed the drain barrier, and the requests queued
behind it on so_seqid.list keep their order, so the server still sees
the OPEN, its OPEN_CONFIRM and only then the next request of that
open-owner.

Releasing the seqid while the OPEN_CONFIRM sleeps, as
nfs4_open_prepare() does, is not done here: another OPEN of the same
open-owner could then reach the server before the OPEN_CONFIRM and,
per RFC 7530 section 16.18.5, cancel the unconfirmed state of the
first one.

Fixes: be05c860d79b ("NFS: Add nfs4_sequence calls for OPEN_CONFIRM")
Reported-by: Bogdan Codres <Bogdan.Codres@windriver.com>
Cc: stable@vger.kernel.org
Signed-off-by: Ionut Nechita <ionut.nechita@windriver.com>
---
RFC, compile-tested only. See the cover letter for the background, the
test status and the open questions.

 fs/nfs/nfs4proc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b..fdae6b8c7 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -2465,8 +2465,13 @@ static int _nfs4_proc_open_confirm(struct nfs4_opendata *data)
 	};
 	int status;
 
+	/*
+	 * OPEN_CONFIRM holds the open-owner seqid. It must be able to get a
+	 * slot while the state manager drains the slot table, otherwise it
+	 * deadlocks with the recovery OPEN that waits for that seqid.
+	 */
 	nfs4_init_sequence(server->nfs_client, &data->c_arg.seq_args,
-			   &data->c_res.seq_res, 1, data->is_recover);
+			   &data->c_res.seq_res, 1, 1);
 	kref_get(&data->kref);
 	data->rpc_done = false;
 	data->rpc_status = 0;
-- 
2.55.0

