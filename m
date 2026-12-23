Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798058516;
	b=z8Jzz5z5m+NlOtRPhhBLtsvTYkA1XpsayZfjSwZhdoEzD/yTTN2aIgAYSmUiXemYkPMG
	 wGTAzgPvbFceZsBmF0qnz6IZ7LhNSaBEYCZO6oi/wakJbj76SwXEflmZ9drovZ444uHGY
	 OSpep/4pIGppONA0P3h6h8o4DIJbQ2VQtGqKFis0WFQkHl3cyT54az2DO0k278BHbqmvS
	 aYHhZGY88IOGaYmTOql4pZTYK06D9aOShoDvm/JfTtvCmIJd6PR/k/np++V38qILP9/QS
	 C/m30rDfb/5YwJQB+/bYwXXrYwl7gcIGRxVgvsQZoyOq70uqabEPt9GJ51lVjsyj6Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058516;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/jldQTjcoo3HA8Nj9ymj3ikqdMKiImOxYQc0STCLRUk=;
	b=v2PMY7mJZ9QPvmbc9OTDm4YTZzMi1Z1DtBlsIFxatKBsOOXmPIprhrdQuE3mXOa2HFBc
	 TUxuAbQWMGSboVffVLUiYRdgDPUFaJU2awUMBHluRkRmrDUsQ6ryArt5wQANWXiOMqPqJ
	 ifPjLPWdgXwx597Bs6m5aQ7ugc1sBlrZShKg0FbZWdxS0YsyFXb5lkmEqmfsimUK6A0j3
	 d66hHwlbtS9nohAiD9xuSAoR/sdHpwXXVaifBcDh2oYsAoQ4bAODMo4j1VT+C+XB7dWU8
	 Vs3m6sCgputCIgCH5h0yRu2XLZMO8/1Ehabgee6GeDjOH6C1iFlK5hF5o2wE1L+OvWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dXHrdBXV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.29
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011029.outbound.protection.outlook.com [52.103.32.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B1F606A334;
	Wed, 23 Dec 2026 20:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B1F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dXHrdBXV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IzFBHYi6e6i3HfhpA1r0/uHURXwPM2FxtsKRdp0FhP6fztw2o+cmj0AQ+0LPgpG4ZHpcuwn5I+leWlaBvYmN8qARVW53N3o97vyikcg1fo0hBfPPRO0zQX/jzBt2NYt87Mg+FLIdg+AFYS4t4JBnVC1C+ljV7fkpBsydgGfSp+ztSf1swWW+xtr/jrGoE000vgQA5prs8LWdpWXBBxudSw4VZbaB7fS8LA1yt6z1J2UklzCr5uUBD5lqaS9lx5wfbWLXVT1T4Ld4BGgK65WK1aZ1tTw8/45hiLsQUogn6D27e24QFBrsBGFK1XnhenMtpBG9sEOhuqBuTiPBjDcHsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/jldQTjcoo3HA8Nj9ymj3ikqdMKiImOxYQc0STCLRUk=;
 b=O2GkNgHkilpxViIkeXFqwnalbyKL/0ePP9muqu/WRqeFSIB8wKp9Yefu1zGv9yvBG5rLsJJh2pJMq2bw5liuQyy5dNOW8QrtbYSC3gTyaQcMAMTmGh8uyBJ//0NXhw2OS3t4zrYyOgWoBccCi3zd6kRcMAU7GFWkd8lvz8ktvXCWX3/jaZhOec5Qd/JCWWiDNoCE1f8MKnTnikbh9IyOoB4IhvD5yCSLcVRCdkJ669dptEP8NeVzd4QMyWZprieURdSdx2eCW+WFXHMgO9imkfS8OVqV2T5l+Os8kHVtUdD94aw2uIg8KxPWYJqjzWRPtpW7b+DmylRvgUn8hrzDcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/jldQTjcoo3HA8Nj9ymj3ikqdMKiImOxYQc0STCLRUk=;
 b=dXHrdBXV/PbLOno/MNNgufWZQUigsQxXwMYJ/lP3mvy0o+lBEWcHqvsiSxiBUkEubWgChP5Rr2wZFlIOW36m2mUN9bXU5igKgyz2H+d5YdWF/qexe+/FXTypbRrJ2I7/NDGbRtFPMc6Rmsa74v4Fhn4nfUCAargad8Bfka0AYFIbR0TTe1TxrLFHEeivmJZngDPI8B0DwSewQhS+/oYVPR1uuRJKPYebr2mG8XWRllR0w3Ban+BbrctfLEEB8HcOduaWPzFm+6KuOsDEYLmLCADvGRa3ki2ZLiEMZBbch9HB1GnVHZH51jbM1IG0QXX5mjFUY8cshQZteXPQK+nTfQ==
Received: from MRWP194MB2957.EURP194.PROD.OUTLOOK.COM (2603:10a6:501:98::24)
 by AS8P194MB1997.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 20:41:53 +0000
Received: from MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
 ([fe80::cfc0:de72:c687:b4d9]) by MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
 ([fe80::cfc0:de72:c687:b4d9%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 20:41:53 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Chuck Lever <cel@kernel.org>
CC: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, Olga
 Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey
	<tom@talpey.com>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"linux-nfs@vger.kernel.org" <linux-nfs@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, James Sawyer
	<james@jamessawyer.co.uk>
Subject: Re: [PATCH] SUNRPC: hash auth.unix.ip entries with a keyed hash of
 the whole address
Thread-Topic: [PATCH] SUNRPC: hash auth.unix.ip entries with a keyed hash of
 the whole address
Thread-Index: AQHdkwSPcG84VC+Zy0iA8OusQj5nf7drFgsA
Date: Wed, 23 Dec 2026 20:41:53 +0000
Message-ID:
 <MRWP194MB29573C26556F400CEB478AE1A727A@MRWP194MB2957.EURP194.PROD.OUTLOOK.COM>
References:
 <20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk>
 <cdf8fb24-db3d-41e8-ac2e-6f62f8b53f84@app.fastmail.com>
 <DU4P194MB297109806F2EF9F702323747A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <8546f29e-2a37-4de8-8c95-e0c57e0b8105@app.fastmail.com>
 <MRWP194MB2957FE98D57A6686DA30D7FCA727A@MRWP194MB2957.EURP194.PROD.OUTLOOK.COM>
In-Reply-To:
 <MRWP194MB2957FE98D57A6686DA30D7FCA727A@MRWP194MB2957.EURP194.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: MRWP194MB2957:EE_|AS8P194MB1997:EE_
x-ms-publictraffictype: Email
client-request-id: d0bdb54d-8b40-41a0-b87c-c44ac8188084
request-id: 298b492b-53a3-46b6-2c84-08df61352d7e
x-ms-office365-filtering-correlation-id: 298b492b-53a3-46b6-2c84-08df61352d7e
x-ms-exchange-slblob-mailprops:
 WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRKYo4SvoePcvK+w5AfkzQt3/JqN4DAqXH8JN7ciAVZ4Jbi3o1NMGwP/q2m32sS/ccUTkRL1mpU0YzKuwLI4JvETiUjZVF1Smj6Jcw41jvOQRAar+Vz994QVMi3QJcC5Kj04Jp8BwkOMi4dcCDxp1a/bRDDb7HJaHnj58JKDz3AxubkQnEBbqkitJTpZYTXnFm2zjlLt8fLG7vzfnlCPfo5FKcTSNnY6rAH4HcmsGCotG2G7sdl1IPnoUu0sYEitT2OrCepP5VkWesOPmLYrECo4Xr2ddQkuiIx85sftSWTpEJWhyhHBXcntDDwF2tO4zmXgmawBPMTQcv3dk/sEftO5CJx9G59E/M13KdXGFjrUH5P+pXypAhnfDjX6V8g1lmcF0Hthsz8PNREIT7XxVxD2EufjOjVWnOiGApz10E7vo2q7geFtQLrzi8oMnSy+xAYG8gFJUwVJyJF58r6NgTp1P1i69sdB389Ycyx9bDL17wy80/2EVBMnyGqrQeqVxVpIlJZAri6xwqmaLiZ4hgFgQwgAwkAXN+Z5J8GS0qDiB91388uL2AR8GXb9iuO/E24Vbb4LqMNgaZfCwjeQE6MXpW9bb4qKT7Y7pstLVzamkc1rFUHNc2wmFhauf6lzjnXzwdJqz0qOFYqliUkIS6XCkpBEsWW55Wu4Huo3TFlpJxDoknExOvstj6ZugxHCR4YQTar2EiLW7Up8odbLk5pGGfxd7qvkIQHVnY3eUWEP8=
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|19110799012|8060799015|31061999003|51005399006|24021099003|24121999003|22091999003|25031999004|37011999003|15080799012|55001999006|25010399006|2604032031799003|38102599003|4140399003|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?OWUwTjdjbXlJRHVNbm0xdEs3NUptVjNtT2grZ3JNSTFneGVjUHBSVVdTOWEy?=
 =?utf-8?B?ZUtQU0NLRkJWenRjUUtUZGt0cWVNemc3cHR3SU94K2x3TzRsdWZoSWIrNVM5?=
 =?utf-8?B?eVo0Mmd5VnZiVW9xbjQ5TUw5OVBrRE5mVVlGM24rOTVoc3RyNjFQV3p2WC9l?=
 =?utf-8?B?UEQzS2pNbWdsZGowRXZGOEVIYklkdDFQR0NJYUxRVjVNZXh2VEJWK2tnbWRE?=
 =?utf-8?B?TWZ4T29RMVBtMElOdm9EUjFpanowR2VHdjB3Q0lPMm5qbk9FczA5dG5XWDZB?=
 =?utf-8?B?Q1pOeTBwVWYvc3B0ekEvZGlINzBCU1lsenBDVkk1VVA4LzVtUzBFa01UblVz?=
 =?utf-8?B?d3YyZU1lK0dueVhLMVAyOFQ0MVM2QmZ1Snk2Y1h5dEZEeE14SlBXUk1qRG5s?=
 =?utf-8?B?VFh3cDBMQ05udHhyTjd2ZEk5VlZxcHVyOXBZR0xYdUJwYU8zSTRodXhualZL?=
 =?utf-8?B?cnpJc0tOODYwdmhzeTZtU0xORStTV01kOXM1OUVUNkZlVy9EYy8vLzloS3hT?=
 =?utf-8?B?OXpYdjJteFVBTjErMkFRYnplQVVBUlhldlJjMGJPclJReWxNdTNoNDhWTXlt?=
 =?utf-8?B?OUJLVThtVDJaUFJxVW1kT240cThsS1IrSXFIcnZCbzF5a3I5aXhGN3hPa3d1?=
 =?utf-8?B?T2g1ZGl3NEg0dGxRMlZrZkNUd2hpNlA3MHExYmNLRW5nS0F4dkh3S2hob09p?=
 =?utf-8?B?UkdkSEVVSTFNTGpZNFVNU0dKalhXZDgxWGg2c2E2UVR6ZWhuUE4vb1dMcy8z?=
 =?utf-8?B?d1lkeGxlVmJRQXF2WCtuVldRMFF6Qmh0eXRCZnFURytiTG1aSWNLVEJrYzVu?=
 =?utf-8?B?QTNYcG5sSktRdDE3ZktteDJiSkJUTW5tbk5aQkxQaE1FMEF5SjIramFrUG5O?=
 =?utf-8?B?WEx1eTIzWGNpdW5JWGpPY0xSbEZsYnV6RnBuK0NCamlkSXpFZjJvb3JtWlJK?=
 =?utf-8?B?UEFmejRBZFlJd281VGdCM1NCdmVFTlJxaHM2cWNQN0QxSTU4SGdFUTYya2NH?=
 =?utf-8?B?WDBJK0lHSy9rdzd0ZnFpZzlmcnBmTTFrb3E1UDl1c1ZRWnpaRXZzeW9KOWdS?=
 =?utf-8?B?VG1Lb3BNUVdZbUdPOEVuL2VNdFN0aGZia1h5YklXSHppSGpqbmxVRUFZdGha?=
 =?utf-8?B?dVg3cDNQQXJFdzd4NUxiMi9aclBWVzhTLzN4NmxTa1BqVUdrRkNwdnQ3bUE1?=
 =?utf-8?B?TklMa25pK05KNlNXSVVOamdIZldVOXcyN056cjJxQmRmVmtmdFZETU8wL2tM?=
 =?utf-8?B?cWMxcUI2bWZqYmxhakpzT0Z1STBtYlM5ZDI3ODlUenRBOGpCK1A1K1FmMTZK?=
 =?utf-8?B?cTBjSkNvSVRweG1IYXlFelNGTGZCQ3F2cTBQRFZjZU9nT0xpT1NLNVA2Mm16?=
 =?utf-8?B?TEpUbFhGWnlFL05ZKzM5MGdOY3ViVDlmSk1laUd6Nk1lMGt6M0ZtbUpuS205?=
 =?utf-8?B?RXpnemJmdTI1RThKL1ZlblQxU01pUzRLbkJZT0dNVllxeHZvV2QyU09RRWpE?=
 =?utf-8?B?SW0xMWZzdmpWY1VaaDBrNUhabFp4Vjg0R1FmcGxtNjNZSWxqTXpwd2k2dFdG?=
 =?utf-8?Q?F1n9/jhtk5crNevviFBEHeRlg=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SkhEbjNRU0pjczBVbmZid1VpME44endGUE0rYjhzYmtZZ3dNUFNjcjhab1Z2?=
 =?utf-8?B?bFN5ZmdrWEdyelE3VCtxcEd6UnRSQmlhVjNUeFZjV1dPaUp6ZTZFUDB6U1ZL?=
 =?utf-8?B?MmJyOVV2VjMrdFlLK0NiR2NZekNhd29EUVdVMjIyRWlnbEtYL3hyemdMbkx6?=
 =?utf-8?B?TXhuTjlMekxtVDdjcnNKQ3A3ZXNLK2c1aU1Icy9RQmw1K0hBTXc4bHlMVVJk?=
 =?utf-8?B?QlEyMFdwRVBGRi9XcG5BWEpJTE9qM0JRWk9xbkdldXJ3WUwwU0EwTS95bW9Q?=
 =?utf-8?B?OVM3MUpScXJTSWQyeVJBMkkrNXVDczFRbHNjRUV4czhQSkg4WnI2alVGNzM4?=
 =?utf-8?B?K25aOC9VSzZwMHRHdmZwMWxRREptUUdZWkcwMFBnbmlCQ3Zoc1hYVDJjSXVs?=
 =?utf-8?B?SEZXaVFWTEpmeFBRTWlZb0JNNkR6OElqWEZKdnRTWFcwNUhQY3hPMms5aEE0?=
 =?utf-8?B?Zll5UjI4cDREeDhxVGxPa1p2VW16OXBzbE1yUnlpcGFBQ2FGTlFtQlFlQ200?=
 =?utf-8?B?NGJ0R3pYcEZxRUM4dlFpdEEyMkt3bDhNWVVSSlpWcVU3R1pvdSs1UnU0anJj?=
 =?utf-8?B?REdwZkN6YzBaZWFMejhOTTV3by9nZXFlMytYRmdoZ1gwWmhkN1FQNHhFVjB1?=
 =?utf-8?B?WW9nVFRVaVJuZkdzSnJiRWlRcXhSdzQxUVZHTGcrNjc0aGFuTHhGaUdhck1Q?=
 =?utf-8?B?Y0dWL3VkYWg1Z0pSdDhkdlVUeHBEdzB1NmpxTlRTSWZBVHpzNkZaT0czRjBQ?=
 =?utf-8?B?SFYwN1dQL2xVYUMxOEhmSnhpdU53Z0xqSXAwNjg2TWhBQTByVnVUTWlKWDJH?=
 =?utf-8?B?RUc5bFdPR3ZmSHpWRjB3UDc5ZDhtZlFlOUdBQS9ZaXRnbklVTHRJY2lkT2tt?=
 =?utf-8?B?dnJZZzNEYW1YMDFRdXVXRDhWekhoOEVPODR6YW9uMmJqL09DaVhyd3BsS2ho?=
 =?utf-8?B?OU9Gb0h4aFJYc3RLek9Fenkrb0tmeGhsQWxqUGtwRkwzZWtnamM0MzNHUWx3?=
 =?utf-8?B?NEUzM3NqRGhPcUhDSTRGcXltai9QRWwrSXUrSEJoY0luU3JJTU53OHNhNWNu?=
 =?utf-8?B?UXJqNkkzakVzMHNFVzhudTZxbGg1enVwWmlkUC9FMEFVcERRNkRYVUhsMFI2?=
 =?utf-8?B?RStJNUM2L2RYdnpERjVOV0M1aUNtT1hsQ3VWZzFoRDcyaThPaEphTVJES0ho?=
 =?utf-8?B?Z3pWMnFySCtWYm8vT0pVU0ZKcUhuRDBmY2ZNNjVSVWRybHora1VhdksvdW5i?=
 =?utf-8?B?b1BGeVRCckh0eUpRY25hOXhzMG1vUkhoZUlzN0tIM3dRV25GUWVHanNRNTVm?=
 =?utf-8?B?eEJqakthTTBCKytsZTNsVFk0aXZjaXNHY1p0OVJxY0txRktjbFZEZlJmVytE?=
 =?utf-8?B?SWlQMXVxYW5oYVcwMHlqMjlRenU1TG91cVFGNTdTQmsxVmQwWmxrOTdWSXBT?=
 =?utf-8?B?cVVFeEY1Y0VTTWk2bGJ6bUdvbGs5bUJRSEk1b24wcmRXNFM1WTRlVjlMdlJC?=
 =?utf-8?B?TDZnOWxtUlZOZE1yUGN2SVloaWEyem8yTllXRmY1V2dRbkJwejNXNGJDam1B?=
 =?utf-8?B?cjdxaWNCTElVaEZpUkFRQ0Q0a2xKVEZzOWM3OXI0NS9SVGM0QkkwS3gyWTFN?=
 =?utf-8?B?NDA3WjNCV3ZEN3Q0YjY5Smc0ZU40NEhERDhFWnlvTnd6Wm5IVG9acm5DSyt4?=
 =?utf-8?B?NGlOZ3pzblpBa1dUcnlSWGVhY2pJdkp5bGN6a1RZalA0eVlKaWNLeWEwR1Ju?=
 =?utf-8?B?V0N4QlhOYVBSY3JPcnl1NzZtU3hXODR4VVdEREhoN3dZbXJVYUZoaVltVUVl?=
 =?utf-8?B?WHhxaE52M1orRFZHS3RUSmE0YUxBTVp2MUpFSlU1STIwelI3bTFxNnN6bVNS?=
 =?utf-8?Q?bUpOO3gD+YXcn?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D45BCC7CFD2E1F4E82EADA3E4653C663@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 298b492b-53a3-46b6-2c84-08df61352d7e
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 20:41:53.4035
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P194MB1997

T24gV2VkLCBEZWMgMjMsIDIwMjYsIEphbWVzIFNhd3llciB3cm90ZToNCj4gY2FjaGVfY2xlYW4o
KSBmcmVlcyBhdCBtb3N0IG9uZSBlbnRyeSBwZXIgcnVuLCBhbmQgcnVucyBldmVyeSA1DQo+IGpp
ZmZpZXMgd2hpbGUgaXQgZmluZHMgd29yaywgZm9yIGFsbCBjYWNoZXMgdG9nZXRoZXIuIE9uZSBj
bGllbnQNCj4gY3JlYXRlcyBlbnRyaWVzIGFib3V0IDE3IHRpbWVzIGZhc3RlciB0aGFuIHRoYXQs
IHNvIGEgc2hvcnRlciBsaWZldGltZQ0KPiBmb3IgbmVnYXRpdmUgZW50cmllcyBkb2VzIG5vdCBi
eSBpdHNlbGYgYm91bmQgdGhlIHBvcHVsYXRpb24uDQoNCkEgY29ycmVjdGlvbiB0byB0aGF0IGNv
bmNsdXNpb24uIFRoZSByZWFwZXIgbnVtYmVycyBzdGFuZCwgYnV0IHRoZXkNCm9ubHkgZGVzY3Jp
YmUgYSB0YWJsZSB0aGF0IGhhcyBzdG9wcGVkIHJlY2VpdmluZyBuZXcgZW50cmllcy4NCg0KaXBf
bWFwX3BhcnNlKCkgZW5kcyB3aXRoIGNhY2hlX2ZsdXNoKCksIHNvIGV2ZXJ5IGRvd25jYWxsIGZy
b20gbW91bnRkDQpydW5zIGNhY2hlX2NsZWFuKCkgb3ZlciBhbGwgY2FjaGVzIHVudGlsIGl0IHJl
dHVybnMgLTEuIFRoYXQNCnN5bmNocm9ub3VzbHkgdW5oYXNoZXMgZXZlcnkgZXhwaXJlZCBlbnRy
eS4gSSByZXBlYXRlZCB0aGUgdGVzdCB3aXRoIGENCnNlY29uZCwgc21hbGwgd2F2ZTogOCwwMDAg
bmVnYXRpdmUgZW50cmllcyB3aXRoIC0tdHRsIDIwLCBhIDI1IHMgd2FpdCwNCnRoZW4gMjAwIG5l
dyBhZGRyZXNzZXMuIFRoZSB0YWJsZSBkcm9wcGVkIGZyb20gOCwwMDAgZW50cmllcyB0byAyMDAu
DQpXaXRoIGEgc3RhY2t0cmFjZSB0cmlnZ2VyIG9uIGNhY2hlX2VudHJ5X2V4cGlyZWQsIDcsNzM5
IG9mIHRoZSA4LDAwMA0KcmVtb3ZhbHMgY2FtZSBmcm9tIGNhY2hlX3dyaXRlX3Byb2NmcyAtPiBp
cF9tYXBfcGFyc2UgLT4gY2FjaGVfZmx1c2gNCmFuZCAyNjEgZnJvbSB0aGUgY2FjaGVfY2xlYW5l
ciB3b3JrZXIuIHY3LjQtcmMxIGFuZCBVYnVudHUncyA3LjANCmtlcm5lbCBiZWhhdmUgdGhlIHNh
bWUuDQoNClNvIHdoaWxlIGEgY2xpZW50IGtlZXBzIGNyZWF0aW5nIGVudHJpZXMsIHRoZSBwb3B1
bGF0aW9uIGlzIGJvdW5kZWQNCmJ5IHRoZSBjcmVhdGlvbiByYXRlIHRpbWVzIHRoZSBlbnRyeSBs
aWZldGltZS4gRXhwaXJlZCBlbnRyaWVzIGxpbmdlcg0Kb25seSBhZnRlciB0aGUgaW5zZXJ0cyBz
dG9wLCBhbmQgdGhlbiB0aGUgbGVmdG92ZXIgaXMgYm91bmRlZCBieSB0aGUNCmxhc3QgYnVyc3Qu
IEEgc2hvcnRlciBsaWZldGltZSBmb3IgbmVnYXRpdmUgZW50cmllcyBkb2VzIGJvdW5kIHRoZQ0K
cG9wdWxhdGlvbi4gVGhlIGluLWxpbmUgcmVhcGluZyBJIHByb3Bvc2VkIGFzIHBhcnQgMSB3b3Vs
ZCBhZGQgbGl0dGxlLg0KDQpUaGF0IGxlYXZlcyB0aGUgZXZpY3Rpb24gcG9saWN5IHlvdSBzdWdn
ZXN0ZWQgc3RhcnRpbmcgd2l0aC4gVGhlDQpwZXItZG93bmNhbGwgZmx1c2ggaXMgbm90IGEgaGlk
ZGVuIGNvc3QgZWl0aGVyOiB0aGUgbmV4dGNoZWNrIHRlc3QgaW4NCmNhY2hlX2NsZWFuKCkgc2tp
cHMgYSB0YWJsZSB1bnRpbCBpdHMgZWFybGllc3QgZXhwaXJ5LCB3aGljaCBsaW1pdHMNCmZ1bGwg
d2Fsa3MgdG8gYWJvdXQgb25lIHBlciBzZWNvbmQgcGVyIHRhYmxlLg0K
