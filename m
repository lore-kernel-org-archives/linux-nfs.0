Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798047572;
	b=lenjEszz29WfIHK/2g8zHAGwTcoAhqHP18OqFEa+QNkhKJciI7i6tCbWNAdWDdopbjvu
	 lEuvFVnyLXZaqzpjw5Sy3XefEHeCXwmFnScnAlQXNqSGVplziANB2pLZiF1BT1/sYq05Z
	 y12gphtVDXN4ZUagCAbGi6yHYMQ6oTlMDkHoIkqzql7M3S3ifp6Uec/TD8NVH6/preTh8
	 Q+jipgnq4fyHB8u0c0s0VBzMGBQRvvCC11CvHUehMxz4pypFRnclMO944CvCcYSgg56wm
	 JT9uEL/2rbuwwKXi7IlNdBDEE/4LLcvQap1e7UNiK18d+UacojvgMPTP9BudDa3kUSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047572;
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
	bh=Z/EBJZ+Y4m2i7x/UFPaG8/mxmcQR1JAoADvQzFEyHnA=;
	b=OoCi/+xYvUfcM3Nsb32fGmEb+hg8xkkWhl5N38encKv72uIFlaOoS1HVWJDt4YV+u0uQ
	 oLc1kbc3IG4VHYhI8LlGvtIDl+j7XyRAMHZH1OM8psek/EtBfpVnN9mt6xDRjs3pOI4HH
	 fYsX7w0Gu8/hspYzJ3JoONCrPao+zPyfMw/dFg6YJToLqxLWR2MDRfBARFVIESL1PwOJp
	 djC5FVyXjG5RAcMdWdvENFjsBc7ltbgM97THcjpKeSqX1rPJ81zROyGP5Zms2ghtSMlFV
	 cdvyOoMK2MV9cY5CtcZqkCSkHNoRFkXZ0FZwvYF2CVorFDFTQEpMs8qt18PojPreOmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="MnQ/dNHT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.18
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazolkn19010018.outbound.protection.outlook.com [52.103.33.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A493D606A31A;
	Wed, 23 Dec 2026 17:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A493D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=MnQ/dNHT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LqnehVmb5qsPmpa6Lq3/pnB2ZqwLZ4Eq7HawXSrLQyN0piH7iFQsnI9WkRwnTNghsbaKKIejMr7+bbnpOAXq/8k2QZElOs8slH9sYtrXyhZ+lAFtjml+LpnbRXGnenRcL0k0aKxTNbkXXZ7dS4XuuMvLXUhYpuRtFumxGEQi9Vy+VZZ86yRmC082W5Xepvi0yk/ZRQ4JCnuA98YOHv0sMRg4+PpnLq8yGC3aC14P1l0rpjq1v5c9qmQWAibyvyTtK5nMeLakmE7oW8zGqYSVCcajxtFZzACm1a09Epat0ELmMUbT6aOA0XyP+nCgScLFmDW1Tx2wz67lAYaIoUT95w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z/EBJZ+Y4m2i7x/UFPaG8/mxmcQR1JAoADvQzFEyHnA=;
 b=V1dpCTKC4GlbCklC77TFBj7NBSb2MlPiKM41vrM1Ah1iyUqQQKiGrA9bVTze7U38FXEe3MeNqrLh8PQVQvRaWFUdu4RLa6KWyVShqAzkKe3NvEZ2y/wkmF+R6Y1eEzBcNPBa/GYhkx9tmHoPWeur0ellMtZg4EnyR2eA6R4mJuFUem8JAhY7H/WbohXrO3XgfFfE1+dMEsxCoO/Hqsjm/fx3iCkt4na/TuDZvs0qseMmkmJd9sHBPuxFhn39bLlyjd5+gLptumUpa2SZJc2ienbpqTc+nlD84Iow3Ni7SSean+g/dSXSyZwAFnFNXkQVfBoAb+uij5jmcIs3Qf0JFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z/EBJZ+Y4m2i7x/UFPaG8/mxmcQR1JAoADvQzFEyHnA=;
 b=MnQ/dNHTYsKQrIsMcP2KUq3Y2fvzAlTMrv8Mr82lPVl1vsa7kQhDPNTu7oE/qwFRTDPXvNQMVBh9e2KGB+r27vRP8OleQvrjKDoSaekMdpWjhNl0hHGbkrdfJUEVESAbnMun46t2MQrgexGwal9dxIEQCLiJUCKRn8xR+UavV3NDzJ3X6WL6g5diNZMtSVA/eCgMUMTjcLJUe+9ARfn8aIfIxwttfqgkozqez12SlDnPYt9twpXbbcF1cLoJ4AqatzQM+AFapiHAqWDZpbCXzU8IrRZ2PKn6dmI7h6jFTKDt+7MIYSxvQ0JTtloBDU0IWqfiIEq+387w8ikUinKJLw==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AM8P194MB1012.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 17:39:29 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 17:39:29 +0000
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
Thread-Index: AQHdkwSPcG84VC+Zy0iA8OusQj5nfw==
Date: Wed, 23 Dec 2026 17:39:29 +0000
Message-ID:
 <DU4P194MB297109806F2EF9F702323747A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk>
 <cdf8fb24-db3d-41e8-ac2e-6f62f8b53f84@app.fastmail.com>
In-Reply-To: <cdf8fb24-db3d-41e8-ac2e-6f62f8b53f84@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AM8P194MB1012:EE_
x-ms-publictraffictype: Email
client-request-id: 5463af55-51e4-45ca-a2b2-5b5f7cc7ea8c
request-id: 3bfbc85b-2b24-401b-4a78-08df611bb22c
x-ms-office365-filtering-correlation-id: 3bfbc85b-2b24-401b-4a78-08df611bb22c
x-ms-exchange-slblob-mailprops:
 znQPCv1HvwUXBahuwteIkQeW30lJPuxO/WjkjJt3K0eSr9wIjOnqQMw/+BDsxG8+bt3oj7Hrirqy/SvSRKHrJlf3J1riB0XG3sSo+zwGQ4ccfn/M9hTOSed7HFhAT2/kSh7o5rc+8eCXARJ/b+scKyNhcT4TKjOB4LTiUUuIyVq/+ObqiG3fkxlyH6OTHTNqkdPkuLbLa58iGYQTYM+9i4e7PGDnQNKYGtDN73MwhVRTfnzKs5GVJGpOQYE6uZs73vEjBUNdbEaja4JFblanx56ah9eZAERdjyKyX/1pS1ymsbB4Na2rZSWis0KTc64k3BIp9E403WsvWapqE8HHcTekH3OoMworgXG8YNZPAcWn6pF5pfiy9/ixbNVDWmP1Ygh2JPSHEjSVt27d9bY33g7lIZhfvMZO/rrqg3UWTYXayskNEvCgmzS23xjIpAQ8A2ho9fP7PEaBL1rMN24oyrOWGQj5N3R0RGtYfCfWfZ6mRsCNM3djHx28ayDeB8Q0Fhw3P3doAO1hGnw6n5myXGcbAQqm3WpYy08SuoLR2PFvB76S4xzbhk6tihRoWD51naickH/EAc51vBaC42nr81BuWOnNVmz9GwH3zZvwJFJ2Z9FND18IpvVJh1jwQDjzZLv7IxCwpBpzI4RIJNE8aXuVcRm2t+kDWHC+LPep1DjxZ4dlLNDO8X+H3dF51Kop6e49rUgZvpPuVjs9SNeazATL0EZE+ecM7dpeaIao6sW4ppyZjVaPLJ6MQQ01nPv1RlU3f1+rczk=
x-microsoft-antispam:
 BCL:0;ARA:14566002|31061999003|8062599012|19110799012|8060799015|24021099003|22091999003|24121999003|25031999004|37011999003|15080799012|55001999006|41001999006|2604032031799003|38102599003|25010399006|4140399003|440099028|3412199025|102099032|52005399003|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?aGFCajkyVEQwNjlENFBpV1paVnRRdjJoVU0xdW5xN2dmc3pQbW1waHVHQ01P?=
 =?utf-8?B?QlZVQ0R1M1VNSnY2dkFZVGJiVUJHN1F2YUs3ZzBVVFZTbUJuYkIwUHRnYjY0?=
 =?utf-8?B?YmtzNTl6RGVMYjRxNVpJbGQwQ2kvRHVvdlRjVWtXNmE2eUxPVjlzYlJ6WWhF?=
 =?utf-8?B?bko4M0tiaHY0aEgvSW1kSTkrSFFjWWFjVDYreGJIWWdVQlB0QlFJQkswVmZh?=
 =?utf-8?B?WXJOelo3dzVGemZhbDZURVFsQmVrOThhbVh1ZDRCenkxMm9BN2lpckZBem1S?=
 =?utf-8?B?dmRYa090RmRMZWp4M05aMkYvZnNXUDFMdWZiaUZpVFV2L2xMQjJXNm9JY1Bv?=
 =?utf-8?B?NlVzcVlnT0Ric21ubzJ1M1d3R3pDREdmTWpEUTZURlV4em04NG9RekZJMmQy?=
 =?utf-8?B?UEh5OVIvSlFuankvQk5uWU5haWlvYVcrcWllcnFiRjFrU05yMWRES3BqcEFu?=
 =?utf-8?B?NUxKUVlUSjhHdEdtRkR1VWpTY2xmS1h4UjM4TVNJUVBsQklmMW50WVd6N1Jt?=
 =?utf-8?B?bzh5cGFJcmZaMTMzVkpwckR4NGo1bjBPaW5zR2lsWDhhQ1pCblhtZ1F2Wkt2?=
 =?utf-8?B?eklCeGtTSzQzK21VSWF2dnJSbE9NVys3aEdzWmwzd280aVpZZEFJeGZyU25o?=
 =?utf-8?B?aTdJU3JiaGNBVG5QNDdQM1BqN05WNDNIOVlVYXFWNVBoNkJUa0U5SVN4YWlX?=
 =?utf-8?B?Y2I1U1dVdkpZLzZGei9sWTM5SUVXQ2gvM1RqMkk1WDVtWVpNOEp2cUg0WjIv?=
 =?utf-8?B?bllpaXhSU0dGODV1Vlgxendwb3Y5cllqeUZGaHBZRFhVMDdvcEVIUW9nc3ND?=
 =?utf-8?B?WVFIbUc0cU5JRFBMN25RbWYzWVpKV0d0UXh4MG5Ob2JydHAyOUlBdTZtYVVo?=
 =?utf-8?B?SUxTQm4zZmlDUWdRQVdwVWVsbkxWcVkzbmJpUmlpYksrVTZsMXd0UFhrL01P?=
 =?utf-8?B?V0xpTVdnZi9qYy96UXlhUHFURktFbUNlSGdjQ3RlZDFFNCswc1pyaHkwUnFh?=
 =?utf-8?B?WGllSEttRWc0SDZGU09BUlF0cUw5ZFN6NlR5ZDdkSmNTS2lJUm1ST0ErMmM2?=
 =?utf-8?B?VU9MOUZZNjltdWZBVVkyZm41Uk5qaU5nanF6dWtOQ2NIUkZnSUVKSDRzalFW?=
 =?utf-8?B?V1VGOG4zdmcxT3hHeTdrajhYb1Y0NVNDS3J3dHMvSm96UjFWWjc4Wk5ZREl2?=
 =?utf-8?B?M0JqQVFKeUlmOUV4czREUnJUeFpUZnNzbUFCd3dOZS94WXNXZFlZQ2xNSnpr?=
 =?utf-8?B?ZlNmQ3l0Vk5vTGIvZEtEa2w0TklsZjZxdHVDYlNGUElmeGd2YXRSbm1OY3JK?=
 =?utf-8?B?M3RWVCtPUzYvRkplVnUyaThwSDVVeDdSS1JlZnkwRXhGaE9icVlJT0xGMXoz?=
 =?utf-8?B?Qk9FVHppalAweUp0YTd2d05pOWlGaGU3MTR0UmQvTGlGaVhjamYzZUdRZjRO?=
 =?utf-8?B?SlFLSkpROGl6Ym1PVm5YNCtNcGo4ZnBCdFhxZzFYUk1CbDVYNTFrZkF6Qkd2?=
 =?utf-8?B?UlYwQm5QaVBFTzVzbWF5NkdUOTU4ZDFwTjMyMGFWaHRRajM2SER4WnEvSm5p?=
 =?utf-8?B?NlFCdTFzbXc2NlljNzJXTjFWOWpzSWIrMHA1SW1FYnB5Vzh2RitaMUNUVGlm?=
 =?utf-8?B?aHcvQlBnYThob3JuZitOUGlZd1RhVVE9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?d1BobllNT0NzRTh5ZVZ3Qy9DT2tFTm52S3BFSlhSSWhsbU1IVW53Y1Njdkxq?=
 =?utf-8?B?b0tWT3lTQk5XTlRjVVVUZm9kRXZsNWUzQ0xSa1BBUzhVVUgzZUJia1J3WDBz?=
 =?utf-8?B?YmVlWXluS3duOEg4VzdZeEVKRUE5WENHcXlmQUZrY2EzSjJsR0dyMUcwUWNp?=
 =?utf-8?B?M1JLUHprNCttcVU3YlQzZ0t5L0gxbUZYMmdadUhyQ1IzQUJRQ3JxK3FnR0tV?=
 =?utf-8?B?Y05Vc0krdlFiK2VNbmN0R0R6dmNsSE1NenhwNC9ydmppd0tuOHIvL2U3MFpy?=
 =?utf-8?B?RVpRNzU5NDYvQ21sOElhR00yY2g0ZERycExMYlBFWkpsdFAzdVNwRWZFekIw?=
 =?utf-8?B?QXdHclNPZGZGUWZrd1JuZENvaTRhVGtRQlJqQVdYNmpxODlUdlVNQWY5bmlq?=
 =?utf-8?B?NldNcGVZOERZNTVadm4weTBMZlV2ZVhLeHZabWl0dXluT0pnL2RSY09jSGdO?=
 =?utf-8?B?WlMzODdEZFF0WnE3T1NJK3dOMmNMQ014Y1BHWGhMSHRlelNjS0VpN3h1ZWV0?=
 =?utf-8?B?Q08zNXJjUEJ6dGNtdjNTa0x0WjJnNUhnamZIUUdpS1poYk9hM0xSdUVNS1BW?=
 =?utf-8?B?VklwVWtBNmVHRWFYYWsyb3BIWFlXRS85Nk4wQVJkY1ZBbGQyT2VlYlNqYU01?=
 =?utf-8?B?eVNuYk9EbSs0RnpiR0xxblBMSXpBbVBRY214K3g5MTM5YlNhMG1yMGQrMHVk?=
 =?utf-8?B?b1RNS2ozelpYRkljdHpqekcvaU1FLzhENGRFNGJSZlNWS0tzTmwrSVpJWGZl?=
 =?utf-8?B?VTdIMm1jK3UyYklKUkhDcmlJcjBGbVUzUGVQNkNvTk9jeUtEM1F1UVJ1RkRl?=
 =?utf-8?B?VnFhS1dicTNGNnJlTFBFdFN3RDVnc2taSkRxWlRJMUhVcWE4U0I1UDlsN0dw?=
 =?utf-8?B?RjdXZW1Qc0RjWTV4UFY4c2Y2RXczRXdJN05KV2xwcmtZNmJ5S0VDZCtQK2Fx?=
 =?utf-8?B?c2c2YWU4WGJ2d3ZaY2QrbTNGQkllUW1RTXpmY05CNnBVL1IvTm85S0JWMDdU?=
 =?utf-8?B?NmZRZ29xQWRUcVh2Z0Rpa0RmRkd1N1pucWxlM0hOWkw2UTFPcDFLZzZmNytV?=
 =?utf-8?B?aUwrYnpUaHJzazRGMGJuTFEyZmRTd3hkR2l3RURyRm84cW0rSXY1OVNUcUwv?=
 =?utf-8?B?U0oyWjZRWVVPaE0rb04rMTNwM1V2QWZ2RWFobkovWXYyWGxLdnlCZU9kWVR2?=
 =?utf-8?B?N0pLR1hGd0tKSzZ5VDZ1aEVNR0toSG5XeVg0ZlR2YzdtNnJJK0pXTXB5bkw1?=
 =?utf-8?B?RlBnOXEwRzdpL01MekpFWnBRVDU0Y2xXYkc3a1lRRVRYMTZZSlpDY1dMOGI2?=
 =?utf-8?B?aUhRSG8wV3ljYWgzMDAvNUtpcW9SWlcyVVZadjR3ZjFOVUFlSmhKcGxxOURr?=
 =?utf-8?B?YlRtbTlXY3hTK25LMDdEMUlxd3dJYnhJNnhnL25wdDZlUnZkemZhYm5CeXFH?=
 =?utf-8?B?Vm1sUjlkN1hNcHRwZlVlZnFGQTlIaHNweFkwc2F0ZEZvZlRTMHkxR09CK21U?=
 =?utf-8?B?WXExM2FmczZjSjhXcmx6TnM5UHBZRFZUdVdWOGhvd3JUY3EyL1dLb3JRcC9X?=
 =?utf-8?B?VFE0bHMrbHZsOHdmME94MzY4b1liRExzcnlYNVc5UCtKaG1mOGVLQkxBMFFz?=
 =?utf-8?B?YkFiVmRoRzlNYm1uUXJVRVBYRVpFdkFnZjdKbkNibTl5UEoyY09uRnM5T0Iy?=
 =?utf-8?B?SlZJQUNITWF1THNwRDhjdFltcEE0ZGhWOEh3elo1Q1VjaDhKTmg3T3g5TDd3?=
 =?utf-8?B?ZVc5aUxjbSswa0Q4c1ZIL0t3cjROYjBwNDV2MTJvcTFGMFl2b1FMb2QvUnA4?=
 =?utf-8?B?N3NBb0prZmVZK1ZwTWc0T3FDZEtkMHlzRmRhUWxVanNzTEFQRXFrVmZEelNH?=
 =?utf-8?Q?xdsrovLC0rX6R?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1F6987A61ED923468D765E3376964D97@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bfbc85b-2b24-401b-4a78-08df611bb22c
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 17:39:29.0185
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P194MB1012

T24gV2VkLCBEZWMgMjMsIDIwMjYsIGF0IDExOjI5IEFNLCBDaHVjayBMZXZlciB3cm90ZToNCj4g
SSdtIGluY2xpbmVkIHRvIHRha2UgdGhpcyBhcyBhIHNpbXBsZSBtaXRpZ2F0aW9uIHRoYXQgY2Fu
IGJlIGFwcGxpZWQgdG8NCj4gTFRTIGtlcm5lbHMuIEhvd2V2ZXIuLi4NCj4NCj4gVGhlIHBhdGNo
J3Mgb3duIG1ldHJpY3Mgc2hvdyB0aGUgbGltaXQgdG8gdGhpcyBhcHByb2FjaC4gMjAsMDAwIHdl
bGwtDQo+IGRpc3RyaWJ1dGVkIGVudHJpZXMgaXMgYWJvdXQgNzggcGVyIGNoYWluIGF0IDE0IHVz
LiAyMCwwMDAgaW4gb25lIGNoYWluDQo+IGlzIDY4OSB1cy4gc2lwaGFzaCB0aGVyZWZvcmUgYnV5
cyBhIGZhY3RvciBvZiBvbmx5IDI1Ni4gVGhlIHNhbWUgcGVlcg0KPiBzZW5kaW5nIGFib3V0IDVN
IGFkZHJlc3NlcyBpbnN0ZWFkIG9mIDIwSyBnZXRzIHRoZSBzYW1lIGNoYWluIGxlbmd0aA0KPiBp
biBldmVyeSBidWNrZXQuIEEgLzY0IGhhcyBwbGVudHkgb2YgYWRkcmVzc2VzIHRvIHNwYXJlIGZv
ciB0aGF0IQ0KDQpBZ3JlZWQuIFRoZSBrZXllZCBoYXNoIG9ubHkgcmVtb3ZlcyB0aGUgMjU2eCBh
bXBsaWZpY2F0aW9uOyB0aGUgZW50cnkNCmNvdW50IHN0YXlzIHVuYm91bmRlZCBlaXRoZXIgd2F5
LiBJdCBhbHNvIGNvc3RzIG1lbW9yeTogc3RydWN0IGlwX21hcA0KaXMgOTYgYnl0ZXMgb24geDg2
XzY0LCBzbyA1TSBlbnRyaWVzIGlzIGFib3V0IDQ4MCBNQiBvZiBzbGFiLCBoZWxkIGZvcg0KdGhl
IDMwIG1pbnV0ZSB0dGwsIGZyb20gcm91Z2hseSAyLDgwMCBuZXcgc291cmNlIGFkZHJlc3NlcyBh
IHNlY29uZC4gSQ0KaGF2ZSBub3QgbWVhc3VyZWQgd2hldGhlciBtb3VudGQga2VlcHMgdXAgd2l0
aCB0aGF0IHJhdGUuDQoNCj4gUGVyaGFwcyB0aGUgcmVhbCBkZWZlY3QgaXMgdGhlIHVuYm91bmRl
ZCBuZWdhdGl2ZS1lbnRyeSBwb3B1bGF0aW9uLiBBDQo+IG1vcmUgY29tcHJlaGVuc2l2ZSBmaXgg
bWlnaHQgYmUgb25lIG9yIG1vcmUgb2YgdGhlc2U6DQo+DQo+IC0gYSBjYXAgb3IgZXZpY3Rpb24g
cG9saWN5IG9uIGVudHJpZXMsDQo+IC0gYSByZXNpemFibGUgdGFibGUgKHJoYXNodGFibGUsIGFz
IHRoZSBORlNEIGZpbGVjYWNoZSB1c2VzKSwgb3INCj4gLSBub3QgaW5zdGFudGlhdGluZyBhbiBl
bnRyeSB1bnRpbCBtb3VudGQgcmVzcG9uZHMuDQoNCk9mIHRoZSB0aHJlZSwgYSBjYXAgd2l0aCBl
dmljdGlvbiBzZWVtcyB0byBiZSB0aGUgb25lIHRoYXQgYm91bmRzDQptZW1vcnkuIHJoYXNodGFi
bGUga2VlcHMgdGhlIGNoYWlucyBzaG9ydCBidXQgbm90IHRoZSBwb3B1bGF0aW9uLCBhbmQNCnRo
ZSBwZW5kaW5nIGVudHJ5IGlzIHdoYXQgdGhlIGRlZmVycmVkIHJlcXVlc3Qgd2FpdHMgb24sIHNv
IG5vdA0KaW5zdGFudGlhdGluZyB1bnRpbCBtb3VudGQgYW5zd2VycyB3b3VsZCBuZWVkIHNvbWUg
b3RoZXIgcGxhY2UgdG8gcGFyaw0KdGhlIHJlcXVlc3QuDQoNCkEgcGxhaW4gY2FwIHRoYXQgcmVm
dXNlcyBuZXcgZW50cmllcyBoYXMgYSBjb3N0OiBfX2lwX21hcF9sb29rdXAoKQ0KcmV0dXJuaW5n
IE5VTEwgbWFrZXMgc3ZjYXV0aF91bml4X3NldF9jbGllbnQoKSByZXR1cm4gU1ZDX0RFTklFRCwg
c28NCm9uY2UgYW4gYXR0YWNrZXIgZmlsbHMgdGhlIGNhY2hlLCBsZWdpdGltYXRlIG5ldyBjbGll
bnRzIGFyZSBkZW5pZWQNCnRvby4gRXZpY3RpbmcgZXhwaXJlZCBhbmQgbmVnYXRpdmUgZW50cmll
cyBmaXJzdCwgYW5kIG9ubHkgdGhlbg0KcmVmdXNpbmcsIGtlZXBzIHRoYXQgd2luZG93IHNtYWxs
LiBQdXR0aW5nIGl0IGluDQpzdW5ycGNfY2FjaGVfYWRkX2VudHJ5KCkgd291bGQgY292ZXIgZXZl
cnkgY2FjaGVfZGV0YWlsLCBub3QganVzdA0KYXV0aC51bml4LmlwLg0KDQpJIGNhbiB3cml0ZSB0
aGF0IGFzIGEgZm9sbG93LXVwIG9uIHRvcCBvZiB0aGlzIHBhdGNoLCBpZiB0aGF0IGRpcmVjdGlv
bg0Kc3VpdHMgeW91LCBvciB3b3VsZCB5b3UgcmF0aGVyIGZvbGQgaXQgaW50byBhIHYyIG9mIHRo
aXMgb25lPw0K
