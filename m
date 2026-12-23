Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798061503;
	b=1jyDWNtBrhj2D5NZlPmGPSGJEu5NWV/QYSiG3CvKWMqOI51zPW+5DEmqbPv22mZXbvrV
	 6JfAEbslPo+LjFJI/t/LZvmFnMOyS8ESicZZhtL0YX6a+j/UAl73pYUKi+tS4dxwewxRi
	 9tA+vjuczqnqxTzbD+UDm5sUfyiH2O6TFHXjPsrYZUOlntCYE+Trgbhg9sdAx0nm5vVjA
	 6LplWJn9ZChk1lyLFYsbz7FBPKZj7QVZU560b86hm0rI0nbVfj9X0r5KFCCdI2Qbi56A5
	 aoElOaMXfga4mtJ5DE5t1NokVTxQK2pRE8XMh4vierKH/oZgBZGel/Wggo1MOfCX70g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061503;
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
	bh=XVLn/otrTJrHOjHrdT8313vbIxZV9lJTmeIGi/YxQDU=;
	b=GjK6TG7YEg3MBHxqP0AXCmyr+KYcEqW0OJfAOf/RzUhbzKtxtIAKy189wp1+sO241WMP
	 6hr3Y54KQhrjDrY1bl9nkzP6ZzmMuS3FbUonScQ2y2Kpd9as1UVEPXDROAfllHb/tvlFU
	 A69OF3FKun+3KqYL6iYlcfjVeG+bPF/DC/20O5Pi59I9mnb7KO9RZ0phX0shDc/m5OVnF
	 m/8nUo0YeI4Y/pN7IkdCtLrAcKK61akIO8GjY4Pi870F16Jf3JuaM1oEqEGxQI+1oGXqh
	 EAydpZ07+Be5SXgC9Rlu31qO3RG914T+2Dh+dYzn742b06nLfn9X+3vluB2EeE+mf4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=k22w75ik;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.13
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013013.outbound.protection.outlook.com [52.103.33.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDF1606A33A;
	Wed, 23 Dec 2026 21:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDF1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=k22w75ik
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v43SLXsRweumVW7cm5ZYoTGQpAMysEs8CvtFs2NOE3iw8/zpRMNW4mjkxdJViLTUEZDPH5xEewO5/wUT94BxL3AAcV54RLmK06uuSjb0Zf8rGvoE8l7VCLn3bA8AYuOw/+hbCPX62cd67hDe6yH4sw9mfJ7BIh6kah066yAfkuJlRTUdsSyUpWjSdc5VAeDnz+8rHQ6SUv+RVer6ElDdzZRlk/jRPe3k7K1j/OQEJhLSC0hQq+dN3hjDBKKIzIWdHmwypVN/+dadLDw+bUZnu0MUZF9Hq2lHXB1rsR65uFHYx5M7qQ3CYqpECrTrSp9GYZRkTMXpQIprNVGS3DgVGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XVLn/otrTJrHOjHrdT8313vbIxZV9lJTmeIGi/YxQDU=;
 b=AF7nRsuFREKnYgB+DxTGhiY2OG1zHIftH5QTz0Vv9nJeCVHSkJNoi5Yot3iNgShi1D0fLofod47wd+HUIzw8c0ZnA2g7a3afkfj7uSMplxnV25me8p7/fSXghiv0v9gG/4YPQf/r8IOJXJX3Iv6hZ8kVMxAQmHaMokZAeeiKZLjXKIQ+LO6CnDP3svJjrVEUbUNUQi/J7Hk9uWseT4k8KbzYlz0JGhx3H4keD0+PjkQkihdR1wI0jS82a0AqaKVJva8jYcA08wnIeTjgw9NPE2GNQF8cleiV5knhFNJSj6wEyZXBHd7wPzRTgUfTlAt6tOs1RqeKIOJ1vBIp6J2Sbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XVLn/otrTJrHOjHrdT8313vbIxZV9lJTmeIGi/YxQDU=;
 b=k22w75ik/vp7qnQPx7ZbFWNgCh8qQ2ZCJMvuSKSPq/Zzv832JZbCHisgPngmivKr1WJcktoTPndm0viKVJE0azxEjITZPcs4EdKrFQKu7Bl8XsIJLJi0NvjJVLlB3+3D7vmX9TsasFMBcR74fTsCj6gYaSl/KZXUUPYl5eJZl09dOKlfwHAvU3Y97RejIGH/0BPJ3sEtUMVn5z9utPbIdewQYFHfCo8K4J3ezKtNSOr2aOqVQ3tAlrx7qDw6776WYqUdwIDuEPqmEgSVpRPHsI8+L0CZPe2lwFfiKytRU+UcuTUIaKHQxGeKSuimmIObo4LT6rvogyCVclUu0uHuDA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by VI1P194MB0670.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 21:31:40 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 21:31:40 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Eric Biggers <ebiggers@kernel.org>
CC: James Sawyer <james@jamessawyer.co.uk>, Trond Myklebust
	<trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Chuck Lever
	<cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, NeilBrown
	<neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo
	<Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, "David S.Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, "linux-nfs@vger.kernel.org" <linux-nfs@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] SUNRPC: hash auth.unix.ip entries with a keyed hash of
 the whole address
Thread-Topic: [PATCH] SUNRPC: hash auth.unix.ip entries with a keyed hash of
 the whole address
Thread-Index: AQHdkyT+cG84VC+Zy0iA8OusQj5nfw==
Date: Wed, 23 Dec 2026 21:31:39 +0000
Message-ID:
 <DU4P194MB29710186D7993F6ED630E585A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk>
 <20261223211833.GJ6642@quark>
In-Reply-To: <20261223211833.GJ6642@quark>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|VI1P194MB0670:EE_
x-ms-publictraffictype: Email
client-request-id: 5570ccdd-6a9e-4834-a226-c8c45ab51bcd
request-id: e83dc726-8b82-4a6d-deea-08df613c219c
x-ms-office365-filtering-correlation-id: e83dc726-8b82-4a6d-deea-08df613c219c
x-ms-exchange-slblob-mailprops:
 zZTkHIKWWP9ynys4vMVANsqrUe+CJJVrakOOIJgBxrOF4H+zBj/eejUW8ElMZp/WM/5vzQ4+yo/FNLGxUk74LSeqvY4pNqeOgkuNzAGvvjrv3JJPVMslXPJZLfUSx34sn1COLa5AkgB4ZrhETD+16rVN3CSgIDpleK4FVSRBI9ZIjcrtQ312DPiLZ+Emx8D8shU+UYDbVs0j5OscYITFjkvELwXeHrXW1jBCgu44wRZO07UUWU6K2G2iszFXw2z9DtU6l+/klmjBK85ZK3f05YxmxzU5BDxAqTp+K/DVqu95eZlOfdmup9DAipu/MQwSqXkQen3CVGS7JyR+7ixQTagWrHlXXbPYdeBcbb/8a4TS8BCPN39/j7CduKv7sqmsEtNbpPU2/4+2qqwqEsNelXdt4xttrlr0BxVHM3VsAuUlgtBm32+k4TKb0+D38dJiqTTWpfhs4wYpR4L59mXJV3C/LTe5Gmv/yGR/IZdhVMuG970ckZYcgxS2C4STl5BLOq9E4llu1bh5jq9NeBVHEE9Bpbyt5sANHpZjB3NDQIY9TKNMGhbizpA0QIfW70ldAfBfJ1rFrtjb5vDX9NW6IeTMe5KrRjzftixLdMAcgjZ7v/fygVpz1VovudxnZfkO00dXUhXEu6OsDHDc2t3iBDBrW0VAEB2gtDMUY0ceWsLXNAMoBNNG9g==
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|19110799012|8062599012|8060799015|38102599003|31061999003|2604032031799003|25010399006|4140399003|16051099003|24021099003|22091999003|15080799012|25031999004|37011999003|24121999003|55001999006|40105399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?UzhMQVJDTDZhMnNqMjNlV0lVVDJTMVl3NUR6V1hONkNiWkpnK0JKTDJBaTdy?=
 =?utf-8?B?Z1JyZzNzckdEUW9NNU13bmxRK2VkVXAvMm1kNW93Qmh1c044S29tYnBSSE5s?=
 =?utf-8?B?N0M0d1hrck5sVUM5bTAzVFppMDJGRjUwTHBTU1pIb3lGbExIczRvWDB5eFN4?=
 =?utf-8?B?VTZySDJBbzlPNE9uVjZiOGw0WENieWJ2V054bHhld2ltcHRLV2xiYTROM1B4?=
 =?utf-8?B?eXo0RUVpOTlTZWprUlphMlh2UnN1WGlBbWlYSUY2a25uZ3VSVXpYNDlQTlgv?=
 =?utf-8?B?YXBidFVIMTlZeWtiODRQUDQ3cFpuMDJ1WWZDVXR1R3d0L214M0VMaUxXMEFh?=
 =?utf-8?B?eCs0elRlck1nMDR3Y1FQNTdVbmZrKzgyc1dPVlZxMVo2TUgxVVpadHdHY2Nw?=
 =?utf-8?B?MUw1UFAyV0pWR0I4ZTZESGlQS0dHakNLZ25ScVpKeHg1dG01L3ZnYldqc203?=
 =?utf-8?B?NDdraEp0ZTJEUFFsb1prMGE5STNKQjViRGVpSDdRcXlqMmtDK2VNTXcxckc1?=
 =?utf-8?B?OFdSTFFjVjlBU21XQUxHcFU0ZTFVM0JHTnphdmRHSlV2MkRuZkc0bUM0WHN5?=
 =?utf-8?B?Ukh5WFcrN3BnOXhzUDNYaGVDNlJPMGVybGxMRjEyMXNlZmNMLzFCMnEvTFQ5?=
 =?utf-8?B?N0ZMcnEvaDEwV3g3bTFqRVJVN1lmcWFoeWJYT1czRVNZWm1SZEJHZExIL2JK?=
 =?utf-8?B?WXc4QWlSalJQdnFOb3Q0UFBWd2RvYW1tUkJvTm5oRWZBQlFkRk0vMzFEYzlL?=
 =?utf-8?B?WDAwaWN1S2VDRWY1bHhCTEZPbzBPeUlaQlNZc09SaHdYT2dEckJVOXFVUTVM?=
 =?utf-8?B?N1RtOXVpS2RMNG5KUkxHVXZHdjNNVHg3V09uVmlaRVQxZm9RbDlXV1pBYjEx?=
 =?utf-8?B?eW5acUVJSlhpSTlwYUVGSDBYU241WnVBU3pYZk41RWFJR2IvaUg3eHg5ZnhW?=
 =?utf-8?B?cGtiaElCa29kTU9IWWRPMWV5dFNxU3BIOGR4ZXl1MlFrTWF4YUJGYXhOMlU2?=
 =?utf-8?B?SjdrRUk3RnRSWDZWa3JiSm5tcFF5TkdydVhZZDNhY2pRQzFnOHd1ZDViR3o0?=
 =?utf-8?B?VnVlK1BxeWhTMEhpajlEMmVxdm1nT1dsQWlFbTFQMm5qU2Fua0RNSlpCb3U1?=
 =?utf-8?B?Rkk3aG5nOUoydDdEa1RFeFBZVkhGWXFkbXNONkloMGRzaGlpU1JGTDlobGZJ?=
 =?utf-8?B?TEZVd0huejlLblhkWFZ1MTdGL2lKK1hlQ0tyMmtaZU9VK0tPMTJ2eG5lN3p1?=
 =?utf-8?B?eUtycklPQzM0NzcwZTI5WGJyR2NHbWx1ZzgydUJMVGpHSVQzb3NwbHFkZnlx?=
 =?utf-8?B?a3k4eEcyOHgxK2NQcVhjTWdLa1BBQ2oxKzR1Q21KUnhMWkd3RXhQaG56WVJw?=
 =?utf-8?B?YjFYcisrcUp1NnBlcmxuVGFWdWVRNnVDWG0rbXRJREtSODV1UFUyMWJ6UGto?=
 =?utf-8?B?Yk9nUWlEQU1qdkw2bTJLWWZlWDJ4eExhdWh2Zy84Vm1LbkhlbitXKzJIWWFK?=
 =?utf-8?B?V2NES0h5VWpCOEZPQUpnMVlYa3Z2QmFrbFQxWUtnSFI4YlRNbDVjU3JBSmsw?=
 =?utf-8?Q?W+rwY+9ttXXFrAIzssjFOGc3NyiPIKaZOfDmydKh2ifP2Y?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dU4zVUFzSm1IS0x2U1o4RVcza09mMkovbE1RTFcwQlg5S3pEWFlKNGJnU3dE?=
 =?utf-8?B?YmJhOHpUNHFYVGwrSFc4Vnl1WXp6WHNNUVI4cVg1WWJRT01WYnBCSjBFOFVF?=
 =?utf-8?B?aGJ2c0wySlc5K3l0dzNja3RVb0dEYnM2UUdwcm45MWVERGVNWDYrajJTUXVw?=
 =?utf-8?B?dWkxNVMzOGhpOTN6S0l3cm1FMEtXQTVsRnFMeHlyemRXMEdMS01UVmVwQjQv?=
 =?utf-8?B?MVFYWnFvMVdrbldLWXlnaTJBbFdqMlZTWGg4dkZ0OUUwUjN4S2xnME1hZGNq?=
 =?utf-8?B?N1VKVHlXTEEzZ29qYURZSDA0YUJiZ3FveksxSjdCVjgvamJFZFFZOHVoZkF5?=
 =?utf-8?B?b2hwT0VIaks5NmdLS3BuTTE5ZlVRdCszL2F1NkxJaXllMEdTN2JHOWJGeE5D?=
 =?utf-8?B?dHgvL09abjBNbStUVUxpRm5xTlFIa3RJS1BaSWE3QVlNeGdDZzlRUC9IS2ND?=
 =?utf-8?B?N093TnZONlNkaEtKLzFVcEZ0ZUFZeFJHQjRURGhxcXM5MkEyOHVkc0hGR3Bh?=
 =?utf-8?B?M01FVU5OV0EwM05wZFlvNThBbXBFNjRVTnoxMUhGSTJHQkhIdWhZNDFjbFNU?=
 =?utf-8?B?aHd1c0xreVp2by9EWm9WZ3FvbHFIMmxMNFlZL1g0RGVQOVFwSHBuUFNxK2Ja?=
 =?utf-8?B?RkN5OHdBVWlZWWtuc1pENW1HalhScGFxUzdQL3VITnJERk5ibCtSeG5EdVlK?=
 =?utf-8?B?aTNZc1o0dStndGh2dThMMG5oL2JTa3M1ZEI4bWlCekRtOXJUU0VheUFCU1Jl?=
 =?utf-8?B?dU5Zam80Y1VsRG0rczJyajVQOVYrYXU1OVpCWDIxQWt5Wlk1SlB1OGJNVU9y?=
 =?utf-8?B?S0dWa29GcDBtR0J0NGxKQjE1bnlNRDJwU3ZoWlhyakgwWDNLMHRrSGRZdVlN?=
 =?utf-8?B?K2RxZ2ErNmdXWjRlYWNIOVRnUHYvaVE0cTJNYXQ2TjFERE5tczk1Q1d0bHVY?=
 =?utf-8?B?RDVFb1ZnL1FLSWE5MG1GYjdZYmxmRUJGQ2NBeXFwMjZGMG82ZDFSMDhZeUhZ?=
 =?utf-8?B?UE00WU9wZ1Ywb1oxN01MVlhuajVhT2wxMk80T0V0MDZEYmVWWU9MNnVqWE1H?=
 =?utf-8?B?TDZtdmhBb3oxNTMwdWJPK3FTOWJha09pU095dWFGOERuWUJWdlpJQm52Vlc1?=
 =?utf-8?B?M0JZYVFqbkc5d3BzWVFwQzR4Y2c2L0NocDZzTndLb3hVVGNkT3RVOHFCeEZj?=
 =?utf-8?B?dUpMeVRCN1JTc0hVNmNJbTZLSGVHbmJuekRrUzlFc3BnUE5zRzdvMHl4ZW1M?=
 =?utf-8?B?N2laWWxWL1Rvdzk4Z2R1eXQ0V1lQVWhnZFMxdDZaRVZxNENFb09wRzc3cFdr?=
 =?utf-8?B?N1lTZGgvSTBmSDM4Yy9KQW9VdC95b1dMRk9VRkxWSlRkblZvanpHaFYrcVNH?=
 =?utf-8?B?OGl1VzJXalA1d3AyRHdGZ0djZG5iYXFDbFFoSUxtRERnb2NTVHBjQU1GazhD?=
 =?utf-8?B?dUkrdm1YUVZZcWJpQzg2d2U5L0tCWC9sdDE5VkQxU1ZONzcxd0h4c2dQY2dP?=
 =?utf-8?B?UWNlb1BnMEc5T0tEcXJ0S0FMN0hQUmZvRittOEJHdVBxQmI4MlJNSStsd2Jz?=
 =?utf-8?B?YXZlL0daWHgwWTlJajRjT0tQRUZuUG1aZEFUc3oydndXMmNvdFVPbEZSVzk3?=
 =?utf-8?B?akI0T1Q1N3lwZGpsQlo4bHpRVGNaREE5VlRFSFZGSWtpM1BKZHovaWtWU1RM?=
 =?utf-8?B?Y2lZUU9jdFBnLzQyZ2szOGtGaGJWb0ZsNFJqZzJLV3lubzdId0x4WDlGWnZH?=
 =?utf-8?B?cStQY1hhRm1YeUJnUk82bklES1Z1QytYM2xKTzdtaXpodVdSaFNXamJyVTZU?=
 =?utf-8?B?NW01azloNlBDdCtBL3VjWHN5MGRkTHY4NDM2V2E3dkExZEhoSGR4VlNHUXlU?=
 =?utf-8?Q?poTdkGRwH3TJn?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <14C42BC8930F4342A2E917DAAAD2786F@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e83dc726-8b82-4a6d-deea-08df613c219c
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 21:31:39.9220
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P194MB0670

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMDE6MTg6MzNQTSAtMDgwMCwgRXJpYyBCaWdnZXJzIHdy
b3RlOg0KPiBUaGlzIGNvbW1lbnQgaXMgd3JpdHRlbiBpbiB0aGUgcGFzdCB0ZW5zZSBhbmQgcmVm
ZXJzIHRvIHJlbW92ZWQgY29kZS4NCj4gUHJlZmVyIHByZXNlbnQgdGVuc2UgZGVzY3JpYmluZyB0
aGUgY3VycmVudCBiZWhhdmlvcg0KWy4uLl0NCj4gRm9yIElQdjYgYWRkcmVzc2VzLCB1c2luZyBz
aXBoYXNoXzR1MzIoKSB3b3VsZCBiZSBhIGJpdCBmYXN0ZXINCg0KVGhhbmtzLiB2MiB3aWxsIHRh
a2UgYm90aDogeW91ciBjb21tZW50IHRleHQsIGFuZCBzaXBoYXNoXzR1MzIoKSBvdmVyDQp0aGUg
Zm91ciBzNl9hZGRyMzIgd29yZHMuDQoNCi0tDQpKYW1lcyBTYXd5ZXINCg==
