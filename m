Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.148.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443563;
	b=uF52Z71qYG3NmXDZX9t2r8p2fpKAnQZ69Vah1d50kdforbR6p1a+gU0JBeo7u+hC+Wsi
	 UvS8WeQGubE1iytadF6npO1EUGaDVkJ3yX6ulNfJpUWAEXMpcL1q44yBj+dFqQIvmUWag
	 kTKRcNpvMnv3u0YsSy3J2sqGsu0R4h8hHA31BakZi2/knjo3E/ximjS8/F/PwRSZrwEsF
	 bGFvL5UEKiXU7vP1KxuAvOIfJeFaNrUGkcVGsRO8YRTpUR2bMJxJD1j3LSMi9VFEy0kys
	 3S9T7j3YCRWW6943y7M/+1e9IbsVn2k9QSElJZ/O1XTGUWETvSxJG7dnnqfLoFr+eYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=f5v6MTrfzqPzMNJxD4hR/yTBV/Op/eCD/VOlglT6Re0=;
	b=x6cCjtvW7Cr793Qwyl4AnYzVcqeQ3Go3P096rHyM91McNUb6NNLwz+cpYZj7GvGntqU+
	 lfdOHxrz8qpzn93LXJLkEfpJP6DCF616H2O8wYs5mTbsjYys3uEaE9MN3hjc7ycCW7Z8C
	 aOzGpGX3/ena9djA0t+jLWILgarmDYZg91vrXzAsNwNKW00Coaq360GKycTT4IHi2p96r
	 6JHrBfn/1tUaFjcwF9S0af6UAfnveEM3isV7sC+RFA7N1hsBhiQpjumJTD4t409nBfXpv
	 NXhaTMOi55dEyHp3ciEUXbq65H9PCkiUTAxzbr5uFgUsgOV7Q7eztE5jTXD2A5+6G8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lenovo.com;
	spf=pass smtp.mailfrom=lenovo.com;
	dkim=pass header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=dKtYglwO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.148.104
Received: from mx0a-00823401.pphosted.com (mx0a-00823401.pphosted.com [148.163.148.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BDA606A31F;
	Mon, 28 Dec 2026 07:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lenovo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lenovo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lenovo.com header.i=@lenovo.com header.a=rsa-sha256 header.s=DKIM202306 header.b=dKtYglwO
Received: from pps.filterd (m0355088.ppops.net [127.0.0.1])
	by m0355088.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p4NQ3348127;
	Mon, 28 Dec 2026 07:39:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lenovo.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM202306; bh=f5v6MTrfzqPzMNJxD4hR/
	yTBV/Op/eCD/VOlglT6Re0=; b=dKtYglwOQanQAYhyZhGKOU+MyZXMkjd3yORT9
	KUfDiJZ6vCGf64rNfzholyy5/cSt3IcCI0LLSd+UvWJ/NtglNJwEVL0KzOR1Haoi
	totBpVSqJ7QupFIe/yLpnkYTGuu7TSr6y+PspRhYyVId3oDqkxFjug6tDPXsqDQF
	7QxRD0ndYXXgO8/DqKATcL8GsjhRdjPEKtcH4ccudSVE7rIyRKZxQlFnDOsci/Jt
	KXOG0zrt+m6PTaVx3UX4SHpTCC2kSmLapSMPCp1PWB129Jz7ZLst5pIcinmbs4ik
	qMWPwWn7hBWlsBbpk1whGmIWzwSA4rwmimP5oyem2+9iJm82A==
Received: from seypr02cu001.outbound.protection.outlook.com (mail-koreacentralazon11013016.outbound.protection.outlook.com [40.107.44.16])
	by m0355088.ppops.net (PPS) with ESMTPS id 4jttrrsedr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 07:39:14 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ULp7lIr1d56s1jgMKlBT9OUKftRH8FDT5R3r2+/xO9doGWbCMmhe8wr99XAZrgZWgAR+tsQyR1GZN9uxBJCYvJSrUsVjuJG77GDauw2xRH9ptQHPKpfwzZKhjiWlkOmqQLUWXsPezRz4KyK+Beg+vjCy1y1JsE0mobZGLoKxFGC9P24AeVun++YPhjUOpgKMu/l/OC87Rdi7jkItVRIFHRIvZ1q7HqWmtRzyaoOM5ZVmJFrGlnS/kXJAj6W3CS4/tn5ePg7eZafZySvt4IbRFekGvpQnN0XsVB4zw+SgZCxzbxWHmXro9gVgURio5riZ8xFkoc5tTowoyDto8zWkew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f5v6MTrfzqPzMNJxD4hR/yTBV/Op/eCD/VOlglT6Re0=;
 b=oRPvYYf6ykaG8bdi/3oY/fYo4p8s4hIHbHc4L0NuG3SNmewI/s1WvnoH4PIVcHmb8GWIXR7tmUqJRZVWAhyPYmZIo6s0xRS6GzShenZpRmRcrEh1yeIVUbHzMMDK/NfSCiDUMW9ZDLw0ILp3FxqqfCn++OmL1iZBTusB3C3ByrT+5wgDluST/qvfbvbqQrrhfnkYKP1Qmz/4Foi3aqBiQ6yJ4P8RcLOERRRGd3GNvy4pcG46qyb/pYS5DNI5FKM863UJUKYhP6/fsxWZ2Hn7QpkH+dttVaqgqWtbRwshFo653BEHniMMFzx30UGBU2SVsYg40dFHookw85l8zApRhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lenovo.com; dmarc=pass action=none header.from=lenovo.com;
 dkim=pass header.d=lenovo.com; arc=none
Received: from KL1PR0302MB5202.apcprd03.prod.outlook.com (2603:1096:820:4d::9)
 by KUZPR03MB9560.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 07:39:11 +0000
Received: from KL1PR0302MB5202.apcprd03.prod.outlook.com
 ([fe80::923d:4104:30c8:d4e8]) by KL1PR0302MB5202.apcprd03.prod.outlook.com
 ([fe80::923d:4104:30c8:d4e8%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:39:11 +0000
From: Quan Quan6 Wang <wangquan6@lenovo.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
CC: "linux-nfs@vger.kernel.org" <linux-nfs@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: nfs: use i_size to decide EOF for direct reads
Thread-Topic: nfs: use i_size to decide EOF for direct reads
Thread-Index: Ad2WnI/oJkv1kInISd+eEekgboQ31A==
Date: Mon, 28 Dec 2026 07:39:10 +0000
Message-ID:
 <KL1PR0302MB5202FCD4F8E5876259770EA88622A@KL1PR0302MB5202.apcprd03.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: KL1PR0302MB5202:EE_|KUZPR03MB9560:EE_
x-ms-publictraffictype: Email
client-request-id: 52105ff5-0476-40ff-95f8-dbcdf55e5062
request-id: a2f957a4-067a-4844-8bd2-08df64b5a9c1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|366016|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 Qgdmq0yAGSuXpzduvvKQ+c2N4OORWeq5QyxIfMAvevJqg6w+9DJZcKBshwtCsT5/c6yHPWLv/nmyeM1bs+TYplLz0mEYhs52dJmuOhBQNoRIDRrKibFPSZR7Ejf5+Kz7kNLsXrJi28/xP12Oyq+xaO0PbWPsx7gsyIornW/ntTeC57wnwfXpT4ZZXrhLEe95r6tx2qUpInNt4k52wfWCzfOOJ6gxMa3qbDAT6HDIDVlL9ruUrnrQZzksYBIfkuKzZS4ULElb5G9WR0MzTMErRKgSuuEQmTOo657IEB6e5/HT2s0i0dnu84lKs8lsN5fHNhUCY5H2SaUnQTOcrT0UgctC43UhGVtGPv1Zh0bncMyL6Aw9/SmiI6mAoR7LYqSuDJ4NaRmvT76Ij0WdD8HOdf3N/GEmOMcjMNnVl4eBJCbSzkUSa8f5BGTEDJ18R+nnmixPzC+dN+FET6Rhf4rEDoy+eh63jPK0imH5IJtPFyvkl1JRouqPT525oFOpitGBSOzDCie7pyvYp2XMztNTqzRfEa4z4pOwVBYqGeiu0BW/SQtMz8YjCh+jBGBh+GVbOR8mfqQGjOkm78yFIe3R5twDYCmlHWrhRMGW7VRsjBTCZQBQuL50Jfaz+yitpJOaJlYi2Pe37NnjeY5IL54emycn8WjyuSrD7PQlZm8QWnE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?YB93T7X9euVhn1HhowOden0YRxl+y6au2+e3Vv1EMcAS5CvHIC4XROJOCA4K?=
 =?us-ascii?Q?ffQV+S+JdtOVd4LEBAtHLmMPoXXy9W+qFtsFyyvSym5nsP9Ae8sxhnGMqauM?=
 =?us-ascii?Q?7SD341qYk9NxbSN/zJSQgi+oD0zkKVCEFVhEhQGu0C1G2F6SUC1RHSgHfOH/?=
 =?us-ascii?Q?B74wvpAUU/TSlGlHetEIxypCfbmYJptl3vRWfq+yuV0aCgOvm6ElFhnELvz8?=
 =?us-ascii?Q?UFB5zGBp7P84d60QNdwwFAM6ac2ohOKIKjLHFjU69L+22H5b6cgYB169GAS4?=
 =?us-ascii?Q?KtBYnXw6v2tIhoeTto7fwsR8y75Da+jgL1GeXwzU/b2i9687QOltc/hKAWwJ?=
 =?us-ascii?Q?rbNFG7Osz/gSKwNSRNsCR8vYlNgskRsQkDk5icWt61pljCTgGA35zLP5d8Pp?=
 =?us-ascii?Q?TLGSO1985k9IJ/M4+Ta1j40Lo1WdLzLlcZ/y3kT1cxRLPWts88yAQ66fQMee?=
 =?us-ascii?Q?vWC3vfADkENXGSFGzV1SGJGQN0M3Daeg44mdgOhx3ght4+GnX/Wm3RU+7FVf?=
 =?us-ascii?Q?ARQXlzuKQ6/MJNXXMkllsoN2Pz6I0sWdRIISx/sgReWcHd/fTPknMkz+yiaC?=
 =?us-ascii?Q?IN7YfvBSMIqI+RISvyl38YlDz/ogHCDsI1Bl2yjnRwpGWnKo77WlImyFeP+b?=
 =?us-ascii?Q?CSLIKlPDLqvdM/rJUkImSSy4wvkXL0Y+c94PBUv8QatPWawIL0vnfsaYKhcF?=
 =?us-ascii?Q?uPoaP4iQ1w+gekhhlOxsqfDBlLGBE8mQSIT1L+iu3zp+zoXUaQhEM1wHcGmY?=
 =?us-ascii?Q?zKNYjnvX6pOgspcVlU3asZpQEoUj8LCvCJCSyhPDdkrfB8+uUfRC7+PdKeOm?=
 =?us-ascii?Q?RxTXcI9IJFsHzUzyIC1KJhxz7O99qzMtMUMtpAqJkOEVEJbXkGzXlnoBnw94?=
 =?us-ascii?Q?D2AGkZrAoy3pehmpkEAVYm/XB0A8xGMzoi4NMIiJQsaSPMNTPaqzpQ/qL3qp?=
 =?us-ascii?Q?HmJN/sNW9qpVPzV14O3acGXiIs7C5S5daD1isI5bNZQFfEx1nqRHLa8ng8LG?=
 =?us-ascii?Q?9G/9ZUNGWDBe+nJWzKkZM5voSAzR97n7+Tfk6eHYd224eWeAkcnFMkE7dY+J?=
 =?us-ascii?Q?2TkUp+QQQqkrEzEiTDGj1LsnGho8QNmLTuf2L9OWIAJ6Xa1gJsegeSgGo6lv?=
 =?us-ascii?Q?57EhfQxBLfrrz3FEDfVFyt+BJhgLOmdgIOuZ0IT7jHE2UCTW2zka6/U+53cL?=
 =?us-ascii?Q?NZxgwVMFv6VXiwkp1fHggIL9dYSiIDYS5zFBtHohDcU2Nu6A8IDQI5j+Vj7t?=
 =?us-ascii?Q?hy1in229HMkACpKmIdf4WYjFwcex2V//TO7UKHOacmte3MWQBr/LEGClveaa?=
 =?us-ascii?Q?GAmvhktaHPvumJqkxhNL5px5MtZXuDji/PPkjP/mGbBw7HwX+OLi3Yn/XFRt?=
 =?us-ascii?Q?KqGx1JxlYlC+3t8TLrz3YsZW+dGh0Q2/JrgBPImErpvWvAzM05EHjwlrgGm3?=
 =?us-ascii?Q?H64QlM45l16pgBQ6ch4odcQ95rh5mD07AnllxYb86QbPohxDgkqj2VWbz1eK?=
 =?us-ascii?Q?1EvDs7evhmR3B/jTHZPTQVA66FQTmAVWHDaPrYlM5Yyt+HJfXn4q4AqUxd/e?=
 =?us-ascii?Q?ltnB9042B3yM46eEoZw+PfWY9GcXRwANWP/ShDTDSrq0mB+WDEmf6w4S/C23?=
 =?us-ascii?Q?yyGiAjmYI1UqGLS0LYQuR6yffm1LoOaiEsdR2ILIALIrVAhb8yeGgWnfO58e?=
 =?us-ascii?Q?cc+MaJr2Pv8MIDrPL5BwM3VtpUzl5EDjlXvS6ktHAfdpgYij?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	lDuUYEn01bn0HrkVEONRUEUHj5kB6/sp9mobAR+DQAMD0eKJ1gqH8GG64dldwyJsRZVlci8KmAN06JycN2UjWk63IMrsMU3NZs6FCu3f3Z04Kf/IkB3HmNnoVC/XgMi0CfHS7telwtvVvWIXFXaPHiO6Viif5iFYXtPlFFxLGiD04eQROrkqo0eoLP474F5uROCW1hZ0mW7DQHiXbsCv+CRwzXcD/6Fn6o4xqRcUpJbiaV/5slg3ID5FUKNlE59pv65m7/9YBww3p49CGPX9HukaLEeOPp0045opSRWh5JUEEhDY+jrJvfmuLer5eFRFVMrrfPoflSchWxRaife+eg==
X-OriginatorOrg: lenovo.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR0302MB5202.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2f957a4-067a-4844-8bd2-08df64b5a9c1
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 07:39:10.9757
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5c7d0b28-bdf8-410c-aa93-4df372b16203
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: THqaGBGvH4tXfYRE+Tbb0yNlANxlmHJl15tHoSsaEFeYqZMrVnW2m4vXlymGtxXgCUFoi4N+tSdH3sHbpz0NKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR03MB9560
X-Proofpoint-GUID: 83B8ub-gfF4xnaxBY1sdnxxtjgQYaqeO
X-Authority-Analysis: v=2.4 cv=GfqCDgXL c=1 sm=1 tr=0 ts=6b321222 cx=c_pps
 a=aFJ95+F8x8mMFWc9D6vWTA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=2RTuljz969oO5usasWGy:22
 a=RP4W769tehEb9jLPIooy:22 a=8k6WQxmsAAAA:8 a=77VbZQ29cIiOE8ATdlAA:9
 a=lqcHg5cX4UMA:10 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyOSBTYWx0ZWRfX01O5vs3u20V/
 B+kc7tEmixm28FeYiEhuwEqoOwMdOBU8XVIRnK69c7DZpYk0QZ73nlAYcAYAtJyRmfvJ6NpetrN
 McwLMIeIyVpVp0OdLzhbT67Z+gnEIoc2ZNHbL/Nwy7n5CGI9oaA7dH5o0QHmH0ZOwyWx21jB9KF
 /s8dYhll9F2UeXXEAPbY07jp//06RBaCFPsatG4YeTRZ6k/MGQkqfO9RSLXeNtfR6QK+WKfiKQB
 WqeDeO6ExZSnD6VRmr/CTGOQLSAdSREF3I94nQrga3/3fpod24g6lJ1g6EEeol9dFtcewv9k1uk
 3v50sgyD+Z4a3ONjNyHZcr98PdZzE2rYk/Ht1aB9dyoIgGBGRvxJpOVKDMQZ1cD5OR8EcfMX2qi
 e9OTvJNFInV/B6orJUJ4PcFm5QjAq+rB64G/G2VTECV0u8U/Qz9A1/lN/93iJern5ws4mVkvNrt
 TbpYWuwegVYRAcQInHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyOSBTYWx0ZWRfX8juZzgFHJVgE
 DOC6UE788rMKWYKTfSG2eKHY3jlSQ7BO7Biooj464+zYJtA41JLRCl0FnyXl/owe/UUWXTTtGRQ
 9zccRx1llOmzoklfhQfRm/KXv7aoTMw=
X-Proofpoint-ORIG-GUID: 83B8ub-gfF4xnaxBY1sdnxxtjgQYaqeO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 malwarescore=0
 clxscore=1011 adultscore=0 phishscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=-20 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280029

From 9d796c463bafd456cb992c954c7ca2477035d8a3 Mon Sep 17 00:00:00 2001
From: wangquan6 mailto:wangquan6@lenovo.com
Date: Mon, 28 Dec 2026 05:53:03 +0000
Subject: [PATCH] nfs: use i_size to decide EOF for direct reads

Buffered NFS reads determine EOF from i_size in filemap_read(): a short
read or an EOF flagged by a data server is handled as a hole and
zero-filled as long as the offset is below the client's view of the
file size (RFC 8881 section 13.10).

O_DIRECT reads only trust the eof flag of the READ reply, so a pNFS data
server whose backing file lags behind the metadata server's i_size makes
the direct read return 0 (EOF) early, e.g. a 20K sparse file is reported
as 4K when read with bs=3D4096 iflag=3Ddirect.

Make nfs_direct_read_completion() apply the same i_size based rule:
when a data server reply reports EOF below i_size, treat the missing
bytes as a hole, zero-fill the user buffer, count the bytes up to i_size
as read and do not truncate the request.

Also make nfs_readpage_result() use hdr->mds_offset instead of
hdr->args.offset so that good_bytes is computed in file offset space:
pNFS layout drivers may have translated args.offset to a data server
offset (dense file layout).
---
 fs/nfs/direct.c | 46 ++++++++++++++++++++++++++++++++++++++++++++--
 fs/nfs/read.c   |  7 ++++++-
 2 files changed, 50 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 48d8971..1060147 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -277,6 +277,11 @@ static void nfs_direct_read_completion(struct nfs_pgio=
_header *hdr)
 {
 	unsigned long bytes =3D 0;
 	struct nfs_direct_req *dreq =3D hdr->dreq;
+	struct inode *inode =3D dreq->inode;
+	unsigned int data_end =3D hdr->good_bytes;
+	loff_t isize =3D i_size_read(inode);
+	bool hole =3D false;
+	struct nfs_page *req;
=20
 	spin_lock(&dreq->lock);
 	if (test_bit(NFS_IOHDR_REDO, &hdr->flags)) {
@@ -284,15 +289,52 @@ static void nfs_direct_read_completion(struct nfs_pgi=
o_header *hdr)
 		goto out_put;
 	}
=20
+	/*
+	 * A pNFS data server may report EOF for a range that is still inside
+	 * the client's view of the file size (RFC 8881 section 13.10).  Just
+	 * like the buffered read path, use i_size to decide where the file
+	 * really ends: treat the missing bytes as a hole, zero-fill them and
+	 * keep counting them as read instead of truncating the request.
+	 */
+	if (hdr->ds_clp && test_bit(NFS_IOHDR_EOF, &hdr->flags) &&
+	    hdr->io_start + data_end < isize) {
+		loff_t end =3D 0;
+
+		list_for_each_entry(req, &hdr->pages, wb_list)
+			end +=3D req->wb_bytes;
+		if (end > isize - hdr->io_start)
+			end =3D isize - hdr->io_start;
+		hdr->good_bytes =3D (unsigned int)end;
+		clear_bit(NFS_IOHDR_EOF, &hdr->flags);
+		if (dreq->max_count > isize - dreq->io_start)
+			dreq->max_count =3D isize - dreq->io_start;
+		hole =3D true;
+	}
+
 	nfs_direct_count_bytes(dreq, hdr);
 	spin_unlock(&dreq->lock);
=20
 	nfs_update_delegated_atime(dreq->inode);
=20
 	while (!list_empty(&hdr->pages)) {
-		struct nfs_page *req =3D nfs_list_entry(hdr->pages.next);
-		struct page *page =3D req->wb_page;
+		struct page *page;
=20
+		req =3D nfs_list_entry(hdr->pages.next);
+		page =3D req->wb_page;
+
+		if (hole) {
+			unsigned int start =3D bytes;
+			unsigned int end =3D bytes + req->wb_bytes;
+
+			if (start < data_end)
+				start =3D data_end;
+			if (end > hdr->good_bytes)
+				end =3D hdr->good_bytes;
+			if (start < end)
+				zero_user_segment(page,
+					req->wb_pgbase + start - bytes,
+					req->wb_pgbase + end - bytes);
+		}
 		if (!PageCompound(page) && bytes < hdr->good_bytes &&
 		    (dreq->flags =3D=3D NFS_ODIRECT_SHOULD_DIRTY))
 			set_page_dirty(page);
diff --git a/fs/nfs/read.c b/fs/nfs/read.c
index 2b70bd2..b298aa1 100644
--- a/fs/nfs/read.c
+++ b/fs/nfs/read.c
@@ -294,7 +294,12 @@ static void nfs_readpage_result(struct rpc_task *task,
 				struct nfs_pgio_header *hdr)
 {
 	if (hdr->res.eof) {
-		loff_t pos =3D hdr->args.offset + hdr->res.count;
+		/*
+		 * mds_offset is always a file offset, while args.offset may
+		 * have been translated to a data server offset by the pNFS
+		 * layout driver (e.g. dense file layout).
+		 */
+		loff_t pos =3D hdr->mds_offset + hdr->res.count;
 		unsigned int new =3D pos - hdr->io_start;
=20
 		if (hdr->good_bytes > new) {
--=20
2.53.0
