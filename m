Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798059313;
	b=Cmpdo6LrIOc69d4KtRbyleM5NoYYfL4kYIQjq+c4ATo7dfAn/uedlIWZCKeg70KG1A25
	 pOFCMQqRQowGcdJyKqsz6ROKEUKkTWJTobryExZNNeM8Uspm3DD52S4kLE7607Li+mAy9
	 ofbZ5PhxKhZ5KMReA/Wo/KXyavuaoQpRQ2i8wxoQNY0FbcjSmUhGbd3IYX4n3YCpRXO20
	 9EB5yjmGl94Gnyq2FxIuAlPudKybeACkxNmYeUW/qTbcbxqMyns6HCGrn/Hl4Q0dvd6vn
	 fOL+ouq4a3jPAZe26DV8gmk4zbz81jXEMWvLuEbXfgg62cq0ZlLCLhvIrZVNyFK6Ypw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059313;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=lLxAPXzIXQGw4vQeSdnNkJtuuu2o958XOGz3/l5MonQ=;
	b=WLrLu9cerk35iVMiiFCTM+KPC/gwO555atR8TDFjxA5BIRfUa29zi+QWsvSI9WhduU+4
	 n9fTmeaX/VJRzEDuS3D4zMmGLjvFNQfQaVwn6C3CT7b5eyjGDj/pvRVpPk+/VCrUuM9qO
	 54QdugISD9GxyewPoIT0veY0Tmk6Kg908uoUHiEocbyNGuM+DlC+uqwPfy+DIPsMDkSDh
	 MOfL2zW3DdvMyCpvL1gNa0+Ba51Xr/K591x/kSZ8QrGrBrvPkqwY9rVU0lvgfKYkN3WV3
	 ipsHQLM1VjqD4GTeefejp6IVT7lVPc9oEGS3p4UQsRjj6Q2Rs4I4f1deI5SLi0XsIoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fp8vWXqL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.85
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013085.outbound.protection.outlook.com [52.103.33.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AD9606A31A;
	Wed, 23 Dec 2026 20:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9AD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fp8vWXqL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xlZhDTJy0EJOUkePcq5x/PbvhnlUkT4TxRL9otLxG9BnL4dlF7IpeY21uIzcNo9KP9WAiiEdDCTOUkDjcJqW/s+HO/XEjtwmf/0o5sYwgYTKlY8U7/YuFYDMVIBsTGpNwZ1wtZW0ipCMlddh4dwx1j+3j5ZnUR/nv4SN2U6RuRm8+6wpHWCoKYzU16fo6YQb9NbboVEZWOCmrkqZ54OLVo7Rno63GdZJh4mH/Ouq/xTzeIZVcoUHcp9R5yVF7wHUO7JRxdskS2oK7P1dVBILv/S3gxCTvmoDMbec0pQsGWABHaHIRRnWc3APx/FpI7KwQRaNcqKbhcRW+rY/L449og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lLxAPXzIXQGw4vQeSdnNkJtuuu2o958XOGz3/l5MonQ=;
 b=ccwD1MgSDa6I+53Erds4tFUsWxq8XplTbzk03uFY20HsyuYyAZRTO0ulaYNTRgHVJCcqgIe6EKxqvvKzZGIX7KbtgBTMZzx4lnfNH/7pQ8wDqBTmewxpSD+XESsxP3BjByg8Ud3bQ8l2rS3711K/95YhtfMkl1JKfgInGG5eoHQBvZwbl4W2s+Fuek2YKTiz5AQu6GOo00VTxCN/eOUWbGzlzqP5sT79Zy3zEmIY/CS3CdFnrl/ZfhipH+zpaNMymfkc+WJDa2ptGBMNfYazIjibE09rQ+Mahpyh0MXQHFh7BOzHDi+WbRitj8/4Q/fyOmBvhTtb488GG4U2nz8yJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lLxAPXzIXQGw4vQeSdnNkJtuuu2o958XOGz3/l5MonQ=;
 b=fp8vWXqL9Qfavn/dXRmGRIFVeT+atW4aiMmvNZW5YeducGS1xTYaaJOU3vplW7oA+rmJSCfib+Iaitzb9KepeHbFdCmp3y1sUZ5tATYLpfLQC2DXoIblYQrEs4ep/hq0D4IxFYMvwR92PfOcZVOUJE8LJb1vOx4MNK2LgmpuvnStqWssqsgy4BtCp22dddRQP9Af3lBd2VTDs9msOLn8OLy57HTuX9t/c8Set34dEzbHwrRkF7dtx3TTYHR7gF8uu8a7Su6K/Q3dxwZG92MyvmtYfzbp51F7xpKrtrXfc7Ds2LTAGBo/LOfHW5JNQDqVAB5ausK9G2lT502CfWGz/Q==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AS8P194MB2042.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 20:55:10 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 20:55:10 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Chuck Lever <cel@kernel.org>
CC: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, Olga
 Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey
	<tom@talpey.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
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
Thread-Index: AQHdkwSPcG84VC+Zy0iA8OusQj5nf7drGcLU
Date: Wed, 23 Dec 2026 20:55:10 +0000
Message-ID:
 <DU4P194MB29718BA10DAE04F6A7F60D21A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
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
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AS8P194MB2042:EE_
x-ms-publictraffictype: Email
client-request-id: 28b1b9dd-579d-45d1-8c9c-e8381537c2e8
request-id: 31198ee6-22cc-4dea-1087-08df6137086c
x-ms-office365-filtering-correlation-id: 31198ee6-22cc-4dea-1087-08df6137086c
x-microsoft-antispam:
 BCL:0;ARA:14566002|2604032031799003|22091999003|8060799015|8062599012|31061999003|38102599003|15080799012|25010399006|24021099003|55001999006|12121999013|37011999003|24121999003|25031999004|19110799012|8022599003|3071699003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?MGNhUFlRMXJrT0hSdm5nQjNabzY5WGkxWWhaWFhSemtBVlp0Wlc4TU9EUEsw?=
 =?utf-8?B?VjhHRUViUThsUjgyT00zN0VYa3pmeFJKdjJrMml4Y3U5SE4wUVBXZkszMjVK?=
 =?utf-8?B?NkxIUjh1eG1QRFVwbmZmdm9nMmNiOHUvWHNwVkpZc2lHaURXTDh6QkRlRitX?=
 =?utf-8?B?TDM4TjJ1SHZiYUdoUmgzTW44SENDRUVZcjYvQlI5WGhEY0JjWWRJa01SSk93?=
 =?utf-8?B?Q2Z0YmpDMkZyczBJcC9ZZDVsbG8zU2pWMlBLOFljdTcvdXBUNGdHQlFYc0V5?=
 =?utf-8?B?dmtXcjUybllXalZwRFZyVGVxOFIrY1RCdm1Rd2s5ZjhzZGw0ZHZ2Tk5WSGt2?=
 =?utf-8?B?ZHQ3MHQ2YW53OU01NUNzUFJFdXl1UDRCV21SMUJIVU5XUzkwZ3RUMXlmbWdw?=
 =?utf-8?B?c1g2UFBHRWpnTW9qekllWDBIdHRxYzBVTWVqZ1pZeEgwTytXd0RjUU1laCtH?=
 =?utf-8?B?dnU2TXoyaHdjM1ZKYXEwemtZcVczbWlySzFMa2NTSU4yZUhOOVZFR1ZiNHJC?=
 =?utf-8?B?VE1aNENlbEFPVm9jU2EycEpNZWtGYmdHRzQ4L0k4YThiRkQ2ZkxjRW15K3NY?=
 =?utf-8?B?SjRkZlJSME1Xd1IrbVY1bnFQb3JVVTVaOVN5bWJCMlNQM3JrR2FJMjVWV01M?=
 =?utf-8?B?YlhvWXZBMUFPSmxqQ25hRXo2VXJmSnVzc3QvVGxlcDkzUlJielhRSUFTajJ5?=
 =?utf-8?B?Z1FPdmRwM0ltenVQYXdveDNHczM0UFVwc2RTdDRBcnZFaEVpa05oTVZvam9q?=
 =?utf-8?B?YmxPbkE3TWNpUXVRYnQrYmFFckkwSEFvMDQxK3VtTkJwdEZKNzFNU0JER3pH?=
 =?utf-8?B?c1Z3a21xUmxYQ0t2NTcrZHpvdmhIaklrSS9TZkRvem1SeUkyNkY5U1JwS1Jr?=
 =?utf-8?B?OWlobGVWSFg0d20zNmM0MGRGME1RN1dHVzJwNWs5Q28zdzY3ai9RWXJWaWV1?=
 =?utf-8?B?cUY2Q0R5N1JUbTF1cHdXcmxZRlcxMmp3MmJsOGlpUGVtUGRsL1NzcFJOV2hS?=
 =?utf-8?B?amVmK3NLUU1BVFBDM2lCWDdiK2E5dVc3MDFtaXlHdEZ1TTdPa2M4VHhON2M0?=
 =?utf-8?B?elcwOUxFd0NkVWFUWGc5UEJMTG9uUERCaTB5a1d0MHVJMnY0eVZSMzdiSzZv?=
 =?utf-8?B?eDBUYkw5WmZSa0JnMGJiTFJQM1VRa1lMbmlaQnVqMHczYTNnMUlEWDlhQ0d0?=
 =?utf-8?B?enRBWFdVTmNnWjBCTjdBWjI4OHdJTHA3Ym9seFlndFBoTFdySHh3KzdaYTZu?=
 =?utf-8?B?MjVFdnowNXU5RHBrYWw3LzQrMnF5TmNYUFVBSGlyRmRPT2F0cW1jQVY4clRP?=
 =?utf-8?B?MVFYY3pMOWQwOUtLK3hwNHlaN3BtUkRMZTNMdk80VEdUOVZCOTZCUEZyYVFp?=
 =?utf-8?B?akcybUV6MUwyNUdjVnhVeDVqdEtOeDBZSDR1T25yNFFhZTJlZFM5L3Y2VE01?=
 =?utf-8?B?WGVpbVRIOGlaWkkyNzJCNld3OVoyK21xZEJKMmV4MEFUUUhhS3FZVlQ0ZU9O?=
 =?utf-8?B?N2s1VGFPM3lHT2pmajFWSmI0NnpEUlhOZitnaWUxak1OYnR2ZGF1VFN5Sk5W?=
 =?utf-8?Q?eCBP44DIB8I7mw2AskpnygxYNs7zUKMfLxOLSK7MMZJ3+W?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OS9YR0d5S0doWGlzcHY5UmZOQU96VFp4aTh4eEZjR0lvbndseDdkVTBWbVN5?=
 =?utf-8?B?VjZTQnptd0NOekFCVU9ZdmluU1MyRkU1RjNTOXNhYUpmVGJIU0M0Z252MzFz?=
 =?utf-8?B?cGorUkJNaFdWNWUrRC9FcXBEaEJtSjNObzV2YVA0MWZ6U1liRW5BMFhTQ01x?=
 =?utf-8?B?SXNYMm1jRkxVVXZ3WXorNENvcUFZU2JmM2hsTU5tbmhiQU1ZdndHL2w4OXhO?=
 =?utf-8?B?TVdjelpNOXZQa2Rpbys1VEtxZzFSL0ZvL0Y1TnBqbUhYSHZmUXliT3BZYzky?=
 =?utf-8?B?aFVReStQbU9oOFhyd3F4V3BXQkhubnJ5bHhmaEN0dWNGbnNkaXJoYi9reWht?=
 =?utf-8?B?eEl2aWdaRFhuTHN6RU9haFd2cUxZS1E3Vkd0dEJqYWZIMXFncHlXT3ExTTVx?=
 =?utf-8?B?NktETUZCWWhLRGtjYkpmMlJrcVJEU2k4dHI0cWxnZFdkQ1RRWXhoMURkS2VZ?=
 =?utf-8?B?dkFvUXVkKzF5TmM5SkMxY0t5bEd6d1dBc0Z6RmRzOEJoVFhScXc1WTNIKzJC?=
 =?utf-8?B?K1UxWXZyM2ZIeU9TaUdERWRGdnNyZzErdjYyKzJ3RGJia3gvRnBEcGtLdFhT?=
 =?utf-8?B?WEtiNTdQN1hIa3ZWZzZqdjhkOERrUGYyTHZPRit6aDBiWTFzekEwMk5KaGc4?=
 =?utf-8?B?OGRNM2FQZEovREU0UzIwNy92bEd5UlJHeHVkYko4ZTNqc3p5QnZZd3pmNEVt?=
 =?utf-8?B?OGE3d2dlWEw2S0NhUURJTk4zTnlnRU12VWFsbWxqbGZNTUt3TmRVZzV4NlR6?=
 =?utf-8?B?T1dYeHVWN2JzSnNPc2Z3bWZ2azlJWitLOTdIZmFyMngxOUxoaW5ZZHFNd01E?=
 =?utf-8?B?SStkL0pySkltQW9zNldOWWZxbFA3SzJjemNuR0lJUUw1Y1JWTVE1NUE5b3pa?=
 =?utf-8?B?VTRBcU9lTFFDbWZpbkVIYUpwaDB2anBFc1lhb0N3QmlZTDZaYzNLa2FKWUo5?=
 =?utf-8?B?QVZTQW1mb3IrbERudDNxVjBMaTQ5eWJEemNkK0JvMm53RUlZOUkzMC93Zy93?=
 =?utf-8?B?ckhOVjc2aGxzT21SeS96ZzliQTZ5N3dKcDNwc212dXYwMzBtUkpuK1Y1WGx4?=
 =?utf-8?B?TFlmV1NtamxFQXlqL1JWWGNTeW9CcWZQa3FNSC9aZXBTbmNPaUR6TUF2NmEv?=
 =?utf-8?B?dWk4OEtNWXF6L21aK2xnYjJuOGc3SENlWnN0S2pKRFNKc0JCMnhSb01MbFB2?=
 =?utf-8?B?ZHkweDd3TjV1YXI2QkRsRytFWW1GMENzQnprTWMxLzlINWtRQWs4NkNyZU1h?=
 =?utf-8?B?U3FESTJ1QUhYL2ZNZDhEK3ZoaTFNMGJ3RXRkYk1vbEFlZDRiemx6aXFrZzVI?=
 =?utf-8?B?QXJDeHlWQVFjYkRBNUpQN3JNT215ZFRac25XNUpDWjRoVmVhRTdPdS9ENU0r?=
 =?utf-8?B?NXN5cXhVaUtxTTRqQzNuWlZqTHhpME1PcjJFaWpOU3VTcWNndjZTSDQ1WUg2?=
 =?utf-8?B?bVJZcFRoT1hnVlZMamVVRERVK1JidjB5RjMrVzRTRlF5aEFuV3I0T2s3MDNh?=
 =?utf-8?B?aDhnbWtZU2NzaG4veHFKcC93UThnNW9LbFcwaGJjeHpPUENWUDl2b1JCM1po?=
 =?utf-8?B?QnViV3NJc081TmdadHFtSklZN2RZWUxZVlRJVWorTytOWGpWRk1GS0o5T25n?=
 =?utf-8?B?cW15Y05VVFpXbkphYS95cWhYemVWb09QRkVpYktmNVF2TWFZRE9oRVBvQ3pj?=
 =?utf-8?B?MTlUSjBVbzViUHpERzVyRE8rVTNiRUtMUjdEMXU4RDNWSklnTGtaWEsvUVF4?=
 =?utf-8?B?eWhla1p5REhCZ0RUamVqYmUrbG10UWs2Y2ovVHg3MmJJZWNmNDl6cWV1UXNh?=
 =?utf-8?B?a1k1VFJqNHVPbENWNG1oZkh4SmtZa2R1TTNlOURLY2MwYUFuV0NQL3I0Szl0?=
 =?utf-8?Q?0pXHmvBmQsdf4?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7E00928F1E978344B1742555073E411E@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 31198ee6-22cc-4dea-1087-08df6137086c
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 20:55:10.2154
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P194MB2042

QSBjb3JyZWN0aW9uIHRvIG15IGxhc3QgbWVzc2FnZTogdGhlIHJlYXBlciBudW1iZXJzIHdlcmUg
cmlnaHQsIGJ1dCB0aGUNCmNvbmNsdXNpb24gSSBkcmV3IGZyb20gdGhlbSB3YXMgd3JvbmcuDQoN
CkV2ZXJ5IGRvd25jYWxsIGVuZHMgaW4gY2FjaGVfZmx1c2goKTogaXBfbWFwX3BhcnNlKCkgY2Fs
bHMgaXQsIGFuZCBzbw0KZG9lcyBzdW5ycGNfbmxfcGFyc2Vfb25lX2lwX21hcCgpIG9uIHRoZSBu
ZXRsaW5rIHBhdGguIGNhY2hlX2ZsdXNoKCkNCnVuaGFzaGVzIGV2ZXJ5IGV4cGlyZWQgZW50cnku
IEEgcGVlciBjcmVhdGluZyBlbnRyaWVzIHRyaWdnZXJzIG9uZQ0KbW91bnRkIGRvd25jYWxsIHBl
ciBlbnRyeSwgc28gd2hpbGUgaXQga2VlcHMgY3JlYXRpbmcgdGhlbSB0aGUNCnBvcHVsYXRpb24g
c3RheXMgYXQgY3JlYXRpb24gcmF0ZSB0aW1lcyB0dGwuDQoNCk9uIHY3LjQtcmMxIChLQVNBTiBh
bmQgbG9ja2RlcCBlbmFibGVkLCAyIHZDUFUgZ3Vlc3QpLCB3aXRoIDIsODAwIG5ldw0KZW50cmll
cyBhIHNlY29uZCBhbmQgYSAyMCBzIHR0bCwgdGhlIHBvcHVsYXRpb24gaGVsZCBhdCBhYm91dCA1
Niw0MDAsDQphbmQgYSBzdGFjayBoaXN0b2dyYW0gb24gdGhlIGNhY2hlX2VudHJ5X2V4cGlyZWQg
dHJhY2Vwb2ludCBwdXQgYWxsDQo2OCwxNjkgcmVtb3ZhbHMgdW5kZXIgY2FjaGVfZmx1c2ggPC0g
aXBfbWFwX3BhcnNlLiBUaGUgZW50cmllcyB3ZXJlDQpjcmVhdGVkIGJ5IHdyaXRpbmcgdG8gL3By
b2MvbmV0L3JwYy9hdXRoLnVuaXguaXAvY2hhbm5lbCwgd2hpY2ggdGFrZXMNCnRoZSBzYW1lIHBh
dGggYXMgYSBtb3VudGQgZG93bmNhbGwuDQoNClNvIGEgc2hvcnRlciBsaWZldGltZSBmb3IgbmVn
YXRpdmUgZW50cmllcyBkb2VzIGJvdW5kIHRoZSBwb3B1bGF0aW9uLA0KYW5kIHJlYXBpbmcgb24g
aW5zZXJ0aW9uIGFkZHMgbm90aGluZy4gSSBoYXZlIGRyb3BwZWQgdGhhdCBwYXJ0Lg0KDQpXaGF0
IGlzIGxlZnQgaXMgdGhlIGRyYWluIGFmdGVyIHRoZSBkb3duY2FsbHMgc3RvcC4gY2FjaGVfY2xl
YW4oKQ0KdW5oYXNoZXMgb25lIGVudHJ5IHBlciBydW4sIGFuZCB0aGUgZGVmZXJyYWJsZSBjbGVh
bmVyIHJhbiA1IHRvIDExDQp0aW1lcyBhIHNlY29uZCBpbiB0aGUgaWRsZSBndWVzdCwgc28gOCww
MDAgZXhwaXJlZCBlbnRyaWVzIHRvb2sgMTY5IHMNCnRvIGdvLiBVbmhhc2hpbmcgdXAgdG8gMTYg
cGVyIHJ1biBicmluZ3MgdGhhdCB0byA1OSBzLiBJIGNhbiBwb3N0IHRoYXQNCmFzIGEgc2VwYXJh
dGUgcGF0Y2ggaWYgaXQgaXMgb2YgaW50ZXJlc3QuDQoNClRoYXQgbGVhdmVzIHRoZSBuZWdhdGl2
ZS1lbnRyeSBsaWZldGltZSwgeW91ciBwb2xpY3kgcG9pbnQsIGFzIHRoZQ0KY2hhbmdlIHRoYXQg
Ym91bmRzIG1lbW9yeSBkdXJpbmcgYW4gYXR0YWNrLg0KDQotLQ0KSmFtZXMgU2F3eWVyDQo=
