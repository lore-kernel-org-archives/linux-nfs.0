Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798054895;
	b=Aw6zWKUkeDHH9SmznIUIFuXT/L5KrxHlRYT2E/vP8HLKyeJas/8BQ8HaEgIxWpwMBZeA
	 7FvPTF5BOBz9xcmJPwQ+c5vypyhvd959rdws33NjNaDgt2G7bxfe2LwIbufQzpR/xOwrX
	 1PQowDEibir6K9jRRyU7dZmMLrASkI4NbTzMThLL19EX3BDJLUHbQr0PAqNHTB52zf7kf
	 C97pAcpwOSlsZqOIU32Uw4bXGZgcfLQVpi28ZcOZ7LaTknyi5bBm2XWF7C/OfrYjSuLTD
	 /yB9JZ0ovJ1U5MpLUgboRGqHZn2PLwj+8PCi6YatJWKiLLc1rKX9pl51nCbh+EJiPWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054895;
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
	bh=xiu3JFh9EmnUbq7ypYRKq7q1krG1TFHWhlMKr0rs1G4=;
	b=eaqyKD3kZI5subY8V00qI09evHaMMLe4hUpa94yxQeeIn8RhGkkBHaaxLqSO/o2ktnmn
	 I2VQti3QUkvowLBugLoXrXn7CWu+wxDTvlWmmXMrMER5kOQ1DWZ41L1qoGFazbmEOrGeh
	 g8m3JfWwGIpNHF69UchFvdUGtODMQjH0xPu3Ug76/BwX/rLrAT3kbeSxc4wQOg2KKHXCP
	 RUUcuWLNgBSBwijysRRHAL6Cx4AWMjwWhNGe84CbrbRU60hzTHBeawGmSO39bJw91d5tz
	 SICEMJVyH/F8U3/1sCBv4P/DHK3d1UP3+y4N9WdRiKmD1o4bEpySb5m0g1hOP1UNZZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kUjisTDh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.21
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazolkn19010021.outbound.protection.outlook.com [52.103.33.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAB3606A31A;
	Wed, 23 Dec 2026 19:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kUjisTDh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LrkUEmRpXHtoyWjfeY3vkVTiEd9K+4uvYf81lNSDS7AIEX9JkWCI8TtGzlS6YPT2hzM/GxCObghZvs+zLyAG5t6sOTSC+J1k7qI1HfWy36FrVAPS14X8eFLynWmuJmAKd8cnw9f3FZZzUuHb0z4vjC/h1IwieQXth4VxjauAvyvMtdUm1wR1f9RCdCzHjrC++t2XbboSJvuFYBXdZLvv4emsTeMVy4/Po6+FwajQ/IPihBa64C8Pl/GCLMDy2oTUJs7xJeDGx8nb5uXaU3uUl4LAN9Q7QOpvcYxGE/Ox9Cn7mcfYr4KglhG9X/XQCns612/2LsqjQluKlqYw3hK+bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xiu3JFh9EmnUbq7ypYRKq7q1krG1TFHWhlMKr0rs1G4=;
 b=C1t83iYKQNGFStO+iw5c3Ez/5VLvSaLCkzujVNO6BexONM5jZsTT5TIO29axILWR5tGUPq7iBIZQEsGHDwsHzk0/Tb0g89oCBRAtAfOzhqnzCeUXXGMjk2OVCeN5WWcp9Ph1WQ0xKAcYJqU2OHc2RbuITctRIqdBkufd+PMh0cvKJHTJoEHBl2MacXBl3dJCFnh34XYatv4oyKZ/tGJUUwLm7xYA0ay2Z0Alr771L1B44OZKz494XLib0hMI9cDB4TpwPBGaF0WOoDAcUUfDdy9HtI/VtOi0nB8HH9+bHwOpOiRdBXlBX0b8IRwSYj55SwoFHSLnS1Q/a2PcSxvPOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xiu3JFh9EmnUbq7ypYRKq7q1krG1TFHWhlMKr0rs1G4=;
 b=kUjisTDh4kgE5kMTPYuz/FhKDpl1fbds1k+9t2NS5+qJQtIlZbvBhlkzjtz8HuikmoT4sJERUB80CS4dyAT+LHopgnk3S2wGRoFoghfcBOLjXjFw2griSbwBjLsP/Ma7Z8F1t1rnDdDSX07J/Etg2VVrN9FKwOFNZYSMCA4/Dew6pDCL7ICgQnFz8b2A0J/H7W1FA7ncPjh71TmjeBqPBtA+jh6asiIaSl+QO5vZvYRkESxqpeFpRrfTEuTJHswW1IgkEyS8TsxlSzyQuThkjddfr/rAxTHaArOKajCC7qWz0h4fhtWxTBA/mQ7AAi3gmcxOKPhh6887X2xmM/NmWQ==
Received: from MRWP194MB2957.EURP194.PROD.OUTLOOK.COM (2603:10a6:501:98::24)
 by GV1P194MB2003.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 19:41:31 +0000
Received: from MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
 ([fe80::cfc0:de72:c687:b4d9]) by MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
 ([fe80::cfc0:de72:c687:b4d9%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 19:41:31 +0000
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
Date: Wed, 23 Dec 2026 19:41:31 +0000
Message-ID:
 <MRWP194MB2957FE98D57A6686DA30D7FCA727A@MRWP194MB2957.EURP194.PROD.OUTLOOK.COM>
References:
 <20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk>
 <cdf8fb24-db3d-41e8-ac2e-6f62f8b53f84@app.fastmail.com>
 <DU4P194MB297109806F2EF9F702323747A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <8546f29e-2a37-4de8-8c95-e0c57e0b8105@app.fastmail.com>
In-Reply-To: <8546f29e-2a37-4de8-8c95-e0c57e0b8105@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: MRWP194MB2957:EE_|GV1P194MB2003:EE_
x-ms-publictraffictype: Email
client-request-id: 0600d855-9b87-4485-9222-d08424f91936
request-id: 020693db-b5c2-40c0-23b0-08df612cbea4
x-ms-office365-filtering-correlation-id: 020693db-b5c2-40c0-23b0-08df612cbea4
x-ms-exchange-slblob-mailprops:
 02NmSoc12Dcj/mAxI/NGvzdUkjNASRo/G+wqu4LXLVPY8DkNs3B0t8ws2hz7fiNUbCTx43edxxgQO2TaldYWeth8GpHhSvIJS9y00JmFcSvmbxdSw5F5VgYMZtWRQRFsh98CAhOnj/pX+WdHtZikUaObpWZmdgbrGXON4u5QYPldUBETT8XTy2bsHuU6bXH54EwFPcykpEg8xVsF2eBeGQgHYlvLVZGqmiTCWt2hGPWNDRa9aOqQyV7Zev0ot3I5AyvDbMCITyNJB0qqsK0LmS1hotfB7dSxCnwk/GUgRTsOfvmi6YEZJSLQspb7m6xb9s5i4mMvWN1KWp6IlyNh9Y9dfTAVBnKR5t9ygXTu4TYx1aBnQmJ5QXCuu5taGfQjkJt8Dc7shKmoQuq5DqkNCNKmRqIIBxzNtJilkCrX2yUu136YbenwVlcTuJWy/NUAfV/jko267OX4Q3R1ZMkmJhj/7PZZnxy+uaEbRznX25cMySrc8XmlaCB+aRiyu1Yw7a005BaYLEhualOAewJaB97PBNJ71LPHs1/S+KVblkAxr9BqjIyDOHn5WcUc9z7FKZBw+RmkHil/zM5/cmiPU0yl/SoZXzMmXUNP8rFx/Hs48R4hsDc0MrxBz2NON7bL6vRgjbDt25Ag9E7oqlHfMMUzYqpyRP1sSLoSmk6upp7UxcCJjT3qkwovu6ZvodcjQwaPZHrIZUahTEmkoEBJyLo1vy7KcbxkUfvbaXQGGVYOyd7Y98YFJ8+ZwdYzDOEG
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|51005399006|4140399003|8062599012|19110799012|37011999003|38102599003|8060799015|31061999003|2604032031799003|24121999003|22091999003|24021099003|55001999006|15080799012|25031999004|40105399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?Yk1EYWJJeHNSUWUrRmxCSERkZzhmcVkwYzR2NURzYUhhSTdwUGg5aDRyR1c3?=
 =?utf-8?B?K0t3ZzJoMXJwYm5qcjRYMndsYkFvamJrTjZGL3Z2UGdoeHVrRTZ3UVQwaDhL?=
 =?utf-8?B?MytZMS94YXM1a3hwcWp4NnZ1Tm02N2ovOEJtazF4bE5RN0JqVXhSbU1sQkdw?=
 =?utf-8?B?L2M0ZVhBc1lxSHVXeDQySC94NXZoMlg2SnN6Rmpnc0JFcTBFdEdYaHIrcGJ5?=
 =?utf-8?B?b0t2VDg4Sm9rWlRhNGhzSVo5b0h6YkV0cWdZdnpMVVhWeEZhY1pOUXVkcE8w?=
 =?utf-8?B?QnhxVUtTOWc0OGlUNUkwMjlyL2pRSmlNTlJ3UGtDd3h5N1Z2b2JORVN1TWsw?=
 =?utf-8?B?RVh4ZVN5Y0Vxc0dRVkw4c0w1UzhkSmJjTTU1cEJWdDNVSDJac0owWEVQRjdG?=
 =?utf-8?B?OGYxbm5lZkEvWnVoRFlLUUN5U0w1YkxqbHdpRXlUWjcrSm5MUkhwMlBycmZH?=
 =?utf-8?B?amFWcS9Bc2RDTDZUOXMvbWxwWGx6Q0VuTThhTTJUM1F4TU85eCswSGI2blND?=
 =?utf-8?B?MVJOdms5Q2NMRS9USU53WmJRaXZWWThwKzNxNUhteXV1R05TQm05QW05a284?=
 =?utf-8?B?RWNTS2JvdTB5UThRb09sMGdOaXZsdnpPVW5IbFJVSC9vV1VPYzlzd2g1NUZh?=
 =?utf-8?B?aVUzOFRRKzkzOVVUWlFSU0V0czJQcm1Ic0hZelpuYnJQdUVBME1OMXR3MDFs?=
 =?utf-8?B?R0t1WWtRS0hVUlpGZFI4YjdJWlVXbytxR2RYR2JNZXBmQi82aHNvNzFGRG1C?=
 =?utf-8?B?Sndxb1dGNFVsYTlIZmY5b3c0a01EU1lKU2tSbE5sOW40KzZBWXpvYUlTbFRh?=
 =?utf-8?B?SDc3UWE4eWVZOFQ5bWZXQzRjalVITjBYaU1LNVh4dXlnUHJicHRJTEs0Mkk1?=
 =?utf-8?B?SE9DbGpkOHZKRlY1UEFiN1RsQi80dGI5aFVWNDdtY1lSenF4R00xYUsweFpP?=
 =?utf-8?B?YWZSSFQ3emZBbFRyQ0d4eXZOMHFoblc3cEd3Rmx4ZW0ybk5LNHJCUUtrQXRT?=
 =?utf-8?B?NUpHYzNvZVY3QmtKMXBEZlptV3d6cWdZN2lEUzdiZi95MVU3d3VkMndtbmpt?=
 =?utf-8?B?V1BSSmFGWTNJL3pSSzhuWHVhSmVtK0ZTc0F4VmVRQyszVjlZVm1NZURmUDZY?=
 =?utf-8?B?RXkyWDhGbGRhY21qTG9lT0FqUUdnNXBVS09SdGhTbVIyOWd1SnZEZnBOcmNR?=
 =?utf-8?B?RTdaaVNyRitObDJYb1l3bEFSV3AxSmhybUdtWUZLbHZMVGFyUnZPenBRaG1s?=
 =?utf-8?B?UDltWXFPbEpmK0VBeTlZcGxkclVGdXlIeUxkZTkzUlQ4UzRQNnhQcWg0bm5O?=
 =?utf-8?B?T2lUZ3pSQ1hoTVIrcmJqQmFHSkVBb25zM2Y3ZWNaUzlRRjdaYTR4T0s0cTZn?=
 =?utf-8?B?YWl6RmdsV2dsOWxmcWNzNHBlT3JVcmdYMzVBcU5aMXhyeE1xRkp6ZmR0bEhG?=
 =?utf-8?B?b1VtbGlCcVFWYUYrVm1uS0I1R2U4WGdPVDZSSk5UM2RQbHhBTU11Y3hjUzNV?=
 =?utf-8?B?bjlqeWtGU04rQkl6UnBZSit1aGtsZTdFRWVoNmdJMnowcXpjQjNTRWlEeGxI?=
 =?utf-8?Q?Ov7+AIu6MM5Ow0sarodUd8r7o=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OU9vTkhTNmRna25VdE5QTnpobXJpdlVmN1JFdlVmTFhXdWZkK0ZRYU9RcU5S?=
 =?utf-8?B?VWY0eVdxOE5ZQUpGK0grTGRGb29ZMVBlZ0J5OEFNblBCbElnVURRRCtFMjlm?=
 =?utf-8?B?ZDdsT2VIcUtrSjUzaDNYRjg4OEdiMDd3N1U2b0RPSlpkZHc1dWNnNy9oZ09t?=
 =?utf-8?B?U3RnRCtJRmhrd25rV01zdzIxUDVRblNEY0c2M1NINUY3c0pkVmxtVlpjVjkz?=
 =?utf-8?B?TWVQVHVjTDRXWjdSNWh0c29sTVZQV1JCWGlycWtINENDdFJjOHJsNllBbmha?=
 =?utf-8?B?cGZlT1FYbWtkejkzbmRPQzJhVldoTTJvUkxCZG0vVzlRMXdmb1VZb3BleXdF?=
 =?utf-8?B?TVhVbExnUGtaRlE4Q0g2NFRTdFpyNXFFZE5KTTNhQnJXRS9NUlR1MXNiL25S?=
 =?utf-8?B?Z2VuOS9sTU1ER0tTL2dYSDA5a0NSeWpESUx6UUZaelVCd1pCemdFaVovZU9C?=
 =?utf-8?B?UTViRGFLUzB3LzdMK29SK1B4aVBNNDZqWUVDNW83azg5TEhEWXJmbzdDZE95?=
 =?utf-8?B?QmprMWEzcTdQQ20yUnpKYU1lODJsVXVwYVRLcjRRT3ppckRGeW5UQ0xldzBr?=
 =?utf-8?B?d3hJMHNVK2lSWlo1U00xVktFNjBBNjBtWkhkeW44ZjIyWEJaell6aU1jQUFC?=
 =?utf-8?B?WWFWNjJIcTcwUHBsOExUd0VDYmEwVFNGWU85czhvSERneWlhWXphK0RmQTVM?=
 =?utf-8?B?Z1JnelBMclg4V1VjK01wUFZKT2lWQVZCNTZKU0tCR3VOUFdwaVpPOC9HQU80?=
 =?utf-8?B?WGp2MGEvVnBsMTM3bHV6bS9XZENyQ21SbVBBWTNXRkhyUVNJWXVtY3hnNUNn?=
 =?utf-8?B?VkRsUldrUHk3N25WdGZJN2NOQjQ0eUhydk1oOFFoT1NudGU4V1ZxWW5IcjV3?=
 =?utf-8?B?bVpUQ2l1VWNFV0ZOdHRKcXpta2ZyZEpvRGlXRzhuUENGdE1RenRhMXJkU1BH?=
 =?utf-8?B?TlVHallOcHRUNnZsUXZQaUR2QUZzdUlIU2JlMWZ5STdEUW5OaUI0aFUyQy9H?=
 =?utf-8?B?Q1VVNHhjYW9zY3BIRStKUXBiVVluVExPa0xtaGlGQloxaFFRUEE2LzhuSFdr?=
 =?utf-8?B?aTZYdWNPRFRnTmlaK1F1Vkl5TXVJS2srUDQ4TUpBeHIwUXBjNjFPS3ozODh1?=
 =?utf-8?B?NjI2U2p2N3dCYzlZSEsxZkRWditRdjMxR3JPR1JObTZqZkRHa2oyTlUwWkJL?=
 =?utf-8?B?dDN5cmVzVFhxTy8vSWNVNW56TTlzdzc5VzMrQnhJeURnbFJoWGlEZzBvbVdW?=
 =?utf-8?B?dTZBb2wxRll1R0tRU2JaU1pHMG0rMUNmcE9qdDlsZDNQSnNPaitDNzk0VkR6?=
 =?utf-8?B?Y0ptQitIK1BBYjVNMjZGR0RhVVhiUUJBdGU1R2N2V1lYenhLRjdob05pUjly?=
 =?utf-8?B?Y2l1LzlsVy9BSVFUT2s0WjJ3QW1rVGY4NXVTVVI4VEFIU051QWtsU1lmaTJQ?=
 =?utf-8?B?MDdHOUUweWRPNTRtc1c5VDhHbVJ6dW8rQWpCZzdrckx0ei96ZEVTckhRLzJS?=
 =?utf-8?B?S1VYc3UxeE54c1laUEtXVUo2Qk5YOTNMK2ZqVjMxSDg1ZFhWQkpxQ0lpS3Mx?=
 =?utf-8?B?Mmk0azJEc1FUNG9HbE45RkdPSXRmbTV4WXMrQ0c3QTVMK0VFUi9yR2VWK0I5?=
 =?utf-8?B?eU9nNFF0Q3ZRdUNPSWU5WGVXZWdTQi9ESFlVMGNIWmRKNXlNZWZaaTZXZzFK?=
 =?utf-8?B?QXI2UTVrMENKMXMvUmRleWh3OEU4VzMwNmxyd2FvZjBJWElZMDlwRklSbzkx?=
 =?utf-8?B?azdUckZYMEVWajcvSHlkVDJWUXlsZVp6N1RFTU5maXdDb2xSZGxCZVk4czlj?=
 =?utf-8?B?VkJtWmh6K1dXM0Zkc0VoNHVaT1FGYmlib0JRUzNqY3pUVnZBVURPbnJ4MFFE?=
 =?utf-8?Q?VIcluTOZ2qLLz?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1787195959ED1D43B5D5B4A0AC92DB86@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 020693db-b5c2-40c0-23b0-08df612cbea4
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 19:41:31.4040
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P194MB2003

T24gV2VkLCBEZWMgMjMsIDIwMjYsIGF0IDE6NDMgUE0sIENodWNrIExldmVyIHdyb3RlOg0KPiBF
dmljdGluZyBlbnRyaWVzIHNvb25lciB0aGFuIDMwIG1pbnV0ZXMgc2hvdWxkIGhhdmUgYSBjbG9z
ZXINCj4gbG9vay4gSSBhbHNvIGxpa2UgdGhlIGlkZWEgb2YgbWFraW5nIHRoZSBldmljdGlvbiBt
ZWNoYW5pc20NCj4gYXBwbHkgdG8gb3RoZXIgY29uc3VtZXJzIG9mIHRoZSBjYWNoZSBBUEkuDQo+
DQo+IExldCdzIHN0YXJ0IHdpdGggYSBzbWFydGVyIGV2aWN0aW9uIHBvbGljeSBhbmQgZGVmZXIg
YWRkaW5nIGENCj4gY2FwLg0KDQpJIG1lYXN1cmVkIHRoZSByZWFwZXIgZmlyc3QsIGJlY2F1c2Ug
YSBzaG9ydGVyIGxpZmV0aW1lIG9ubHkgaGVscHMgaWYNCmV4cGlyZWQgZW50cmllcyBhY3R1YWxs
eSBsZWF2ZSB0aGUgdGFibGUuIE9uIHY3LjQtcmMxIGluIGEgMiB2Q1BVIGd1ZXN0DQooSFo9MTAw
MCksIHdpdGggcnBjLm1vdW50ZCAtLXR0bCAyMCBhbmQgOCwwMDAgbmVnYXRpdmUgYXV0aC51bml4
LmlwDQplbnRyaWVzIGNyZWF0ZWQgZnJvbSBvbmUgLzY0IGF0IGFib3V0IDIsODAwIHBlciBzZWNv
bmQ6DQoNCi0gV2l0aCB0aGUgQ1BVcyBidXN5LCBjYWNoZV9jbGVhbigpIHJlbW92ZWQgb25lIGVu
dHJ5IGV2ZXJ5IDYgbXMsDQogIGFib3V0IDE2NSBwZXIgc2Vjb25kICgzLDAyMCByZW1vdmFscywg
bWVkaWFuIGdhcCA2LjAgbXMpLg0KLSBXaXRoIHRoZSBndWVzdCBpZGxlLCBpdCByZW1vdmVkIGFi
b3V0IDcgcGVyIHNlY29uZDogcmVtb3ZhbHMgY29tZQ0KICBpbiA1LWppZmZ5IGJ1cnN0cyBzZXBh
cmF0ZWQgYnkgcGF1c2VzIG9mIDAuNCB0byAxMCBzLCBzaW5jZQ0KICBjYWNoZV9jbGVhbmVyIGlz
IGRlZmVycmFibGUgd29yay4gQWZ0ZXIgdHdvIG1pbnV0ZXMsIDcsNDEwIG9mIHRoZQ0KICA4LDAw
MCBlbnRyaWVzLCBhbGwgZXhwaXJlZCwgd2VyZSBzdGlsbCBoYXNoZWQuDQoNCmNhY2hlX2NsZWFu
KCkgZnJlZXMgYXQgbW9zdCBvbmUgZW50cnkgcGVyIHJ1biwgYW5kIHJ1bnMgZXZlcnkgNQ0Kamlm
ZmllcyB3aGlsZSBpdCBmaW5kcyB3b3JrLCBmb3IgYWxsIGNhY2hlcyB0b2dldGhlci4gT25lIGNs
aWVudA0KY3JlYXRlcyBlbnRyaWVzIGFib3V0IDE3IHRpbWVzIGZhc3RlciB0aGFuIHRoYXQsIHNv
IGEgc2hvcnRlciBsaWZldGltZQ0KZm9yIG5lZ2F0aXZlIGVudHJpZXMgZG9lcyBub3QgYnkgaXRz
ZWxmIGJvdW5kIHRoZSBwb3B1bGF0aW9uLg0KDQpTbyBJIHRoaW5rIHRoZSBldmljdGlvbiB3b3Jr
IGNvbWVzIGluIHR3byBwYXJ0czoNCg0KMS4gUmVhcCB3aGVyZSB0aGUgY29zdCBpcyBhbHJlYWR5
IHBhaWQuIHN1bnJwY19jYWNoZV9hZGRfZW50cnkoKQ0KICAgd2Fsa3MgdGhlIHRhcmdldCBjaGFp
biB1bmRlciBoYXNoX2xvY2sgYnV0IG9ubHkgdW5oYXNoZXMgYW4gZXhwaXJlZA0KICAgZW50cnkg
d2l0aCB0aGUgc2FtZSBrZXkuIEl0IGNvdWxkIHVuaGFzaCBldmVyeSBleHBpcmVkIGVudHJ5IGl0
DQogICBwYXNzZXMsIGFuZCBjYWNoZV9jbGVhbigpIGNvdWxkIGVtcHR5IGEgd2hvbGUgY2hhaW4g
cGVyIHJ1biBpbnN0ZWFkDQogICBvZiBvbmUgZW50cnkuIFJlYXBpbmcgdGhlbiBzY2FsZXMgd2l0
aCB0aGUgaW5zZXJ0aW9uIHJhdGUsIGFuZCBpdA0KICAgYXBwbGllcyB0byBldmVyeSBjYWNoZV9k
ZXRhaWwuDQoNCjIuIFRoZW4gdGhlIHBvbGljeTogd2hlbiBhIG5lZ2F0aXZlIGVudHJ5IHNob3Vs
ZCBleHBpcmUuIE9uY2UgcGFydCAxDQogICBpcyBpbiwgYSBzaG9ydGVyIGxpZmV0aW1lIGZvciBu
ZWdhdGl2ZSBlbnRyaWVzIGFjdHVhbGx5IGZyZWVzIHRoZW0uDQoNCkknbGwgc3RhcnQgb24gcGFy
dCAxIGFuZCBwb3N0IGl0IHdpdGggdGhlc2UgbWVhc3VyZW1lbnRzLCB1bmxlc3MgeW91DQp3b3Vs
ZCByYXRoZXIgc2VlIHRoZSBwb2xpY3kgZmlyc3QuDQo=
