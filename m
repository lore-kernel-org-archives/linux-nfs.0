Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798882556;
	b=EZyStaWvLSj4eLkzdE22OPGANe4k3wAp9lMckCs3aqkFvB9AgIBY1Eo60rAHLihaYDUs
	 HVsM0DqUAfMpc5gkEDCOohvyG6/04zPoZXTbOneDWnLrP0dyOMcXuPpsfRdWANnEOkgyd
	 UrrfNOCKIHaGAsBLuNwkAc8kDJy2FTiOAK0ghzwMIAUToSI62T2dVgzP8Y4lFcgXUTgGt
	 DRuyLpIgrRJnTqfu/TnpU6lO/IaAypyybS2J3a4BXT69VZfS06Osmfl6LtaYlbi1YiSrF
	 g8QxJpnNs+1Mc4CKZulLb2PaqsdhG/mRZLkZ7IJlNJKSWqFl3QXo+X84oW7Wdy0/7kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882556;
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
	bh=Rl/LdOzxA+sj1heOThV4Vb8JuYzNMVYy1c8kSUMK/KI=;
	b=y+paXfY7BvMQpGpd4dpZRmE84YbruWSuVj+WkieXc25waNIGkc2PM5mEDB5IsQ2I2nO4
	 8Fs8PYBgYshWT1D03anu/bskBVEIO10OvlvkACS/NQEWAxDFOFWRuEuDLgWBnyunzzVZe
	 1lE5mWGEfLsk78o6CH3698XsR0zAasAs8hNdRrMWYEg+CkFZKHj0nekjz6W4Op5V0hVV/
	 1r8DN4cU4FKGKKCZt0EXsksEc0gDK1SQnM7+Q73fOCD9DQ3mzzicmg7v93mAc+kx/abi0
	 JnfvDgqkEgIv13Dz7N04AqNViI97kN5ipfZkqIYyJ5kAR7txk6WZ+/JRRbaOM0wbqbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="U+5ap/2r";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.24
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011024.outbound.protection.outlook.com [52.103.39.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826CA606A31F;
	Sat,  2 Jan 2027 09:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=U+5ap/2r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OwqQly2zSS8bhUJfBGp3rb2SeKdLA2t8kD009aa6WBI7KW6hWpNejCECMkHQxSP5LB0pcGAiuhP+sFRCTgQY+4uLV4a5c29R8K+uNWBOD2k/mGd4GvlRaq1OipViT1UvHpyRaZ5nMlEY/QQh5IN5F/SDZ8LwAjxVbry0lGMF3hPCHo+jQ+MSRDTT6ZRPrVTFN4Fu5Yl4Gr3VtXD0PQ3qR5MQlj8B/bVtV5cjzAI7bUg+mfMKttlz1MqbnUPn0WKD/GhtAgNAzcMp8dfTpj5yGbG3FOnz4G53kPAr4xT2PyXhFZxLpB4+Rg+pkm+46dFY+ENpyPQjk6304bRURMFYjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rl/LdOzxA+sj1heOThV4Vb8JuYzNMVYy1c8kSUMK/KI=;
 b=EPTc2OxqlIWuknrjyVMZs5+9fudhuuxmUbAthiu9iY1yW/RWV+QSAMxy47uvI7rlqlbLzVPJnxnGXWcrXtWsWe3n/ao1q1aQ4cSE+++L6E1cMsx8FZlV8I3BQhcfJ76i45hkitiCi4cGgcClzIMIaswQxt5HHU2+OYpRgEeV9BlDtTKGnhevyUXRG8v4JA8FEk778ZdENwbDczfkVrU2x3ZNwxHS7DEAdfb1ayh5Eoq74ygU/nFzgxBdcC/Xzb9Wfx4WH1ymJ/yh3vCKduQb+6tYp05DyLrJYFPPE3KCO7t1llsT6nS8LTHQFFkvvLa4Qgp45qBA3g2XozKOBPnalA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rl/LdOzxA+sj1heOThV4Vb8JuYzNMVYy1c8kSUMK/KI=;
 b=U+5ap/2rL7kBEsDehIo3DF9sKXuuQ3uIYvTT/mnmVNWrDXeC5dxcN5Vaai3gwc7aKMcCj873UExxbSLMXSWKgITRlmOY1pZ23CzO9sXTqYjDng6lXCNCyhkUprqYsN2YACDfp/y8P8JIVWUttj8/RrsTL0J/xVOtS0A56j6Oy+3qESb5oqxArFbI3BN8me/8hMgeqJVafiP1QAuPRcQvLAAKEoiwxx/3KjvO8t6LDNpXhoMu82UdUJzQrnObni1yLfROCxHueWihYDk3XQq7XAuNrvoqA5OONCVZzI1aPo2HBhRx+A/TA+BNmkECRyNPgkNNUMMQUsDzJHZcZzFu6g==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by PR3P194MB0618.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan 2027
 09:35:51 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 09:35:51 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
CC: Benjamin Coddington <bcodding@hammerspace.com>, Chuck Lever
	<cel@kernel.org>, "linux-nfs@vger.kernel.org" <linux-nfs@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH 0/2] NFSv4: keep TLS mounts separate from other mounts
Thread-Topic: [PATCH 0/2] NFSv4: keep TLS mounts separate from other mounts
Thread-Index: AQHdmpyoyoyRiuAoxkiPWLCYT89svw==
Date: Sat, 2 Jan 2027 09:35:51 +0000
Message-ID:
 <DU4P194MB29716359CD0B784A71C45A48A72DA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20270101-nfs-xprtsec-merge-v1-0-fbbeaa262370@jamessawyer.co.uk>
 <ac290f3c862c8c60b72eb5c7aacf82d0ec6c2e58.camel@kernel.org>
In-Reply-To: <ac290f3c862c8c60b72eb5c7aacf82d0ec6c2e58.camel@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|PR3P194MB0618:EE_
x-ms-publictraffictype: Email
client-request-id: 691ddfc3-9637-41d7-812d-8acf232da377
request-id: 56cd9616-9c3b-422b-aa3b-08df68b3cab3
x-ms-office365-filtering-correlation-id: 56cd9616-9c3b-422b-aa3b-08df68b3cab3
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|8060799015|8062599012|261223233016899003|51005399006|38102599003|24121999003|55001999006|24021099003|37011999003|25031999004|15080799012|22091999003|31061999003|25010399006|4140399003|3412199025|440099028|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?N1JWVWtCbFNqUVVxWHBpaXYrWlhmb01DeHZIT1RtUFJxcVluWXRRc3ljTUpT?=
 =?utf-8?B?MHJqTDVVZDR0aHBGRDhYYURhbXVidUw4d1Q3RXRFRWQ4VDNkU3ZKNC9MYU1Y?=
 =?utf-8?B?Z1ByeVJYaWs4bHFIVWpHN3REbzdBTm9GamI2ZHVwMDk5N0hRWEtGNVZweVha?=
 =?utf-8?B?dTJScit0dTd4NGZ6VllPcjlkVHFnSFhSSHlrcWZZUjJDOHNhY0dqOHp6WU1w?=
 =?utf-8?B?NVFMRDM2WUJwSHhKUktVdTVPTDVUL2RtYlo1VTB2b1V5bndjNVJzUmlyLzl5?=
 =?utf-8?B?MzgwdXVaZ2Z6Sk56ZFRYdFBNdXo4THNNNHFkV1ZmZEpINUFPY0R2MXUrRU8r?=
 =?utf-8?B?dFREb0JLcmlMV1plWXZ3YTZQbU5kZzNnQ29EQ0t2VUZIZERVT3RWU0dlMnhy?=
 =?utf-8?B?L2tPQkJWaUJSZjFRcW5XUkFqc243MHQ3NEsyL2ttN2J0TER5WndUeFNmY256?=
 =?utf-8?B?WWozN1I0d2t1U3Q5SWRDeHZJc1VKRWhwNzl3a04yOUtlcFRzNzJQdHdvQ2Vh?=
 =?utf-8?B?UnRIUHNTK0d6VXR4dHd1TmpsNHdXbnAvU2E2MTZhQUpvMjVuM0tNdzkyM1Rk?=
 =?utf-8?B?dENLdVBCNldlZ0hvdzRNaFRWQjhLRTJrMklwM01GRy81TllWNzNPSFdlYitQ?=
 =?utf-8?B?QTM3MUV5bW92NGRjVkxkcDRKSWhqZmp2Vkk3eUFJSTQ1VHNZeEtBZFR4WTBB?=
 =?utf-8?B?aWpDaDY3a3g5U1BLUE1iTEhYRVBycUNXdW12ZldPQWpXN040U1dIV21hUVpL?=
 =?utf-8?B?N1l0WWw2UkloYnNTak42b1hkZnlKTXdYdDExNndCOXFtcnNnb2FQRmpqcWZv?=
 =?utf-8?B?MEFScEQ5cVN6S3JkeWtPYndBRExJekpFbFp6SjJVSUc5K3E0SkM2cSs5VmJ6?=
 =?utf-8?B?SnZ5WmJ1MlAvOVoyUktwTFBQYmVybkJWR2RzVEVQN3RWUjRqZHZwbmhRVS8v?=
 =?utf-8?B?OWE0cWp5dUZCSkdKVWVMc0EycDJNQjgzOEt6VVhwbWJuR3g0cGV1UUlWcStM?=
 =?utf-8?B?OEdvek8yUEVQbE84dG8za0ZwS1M2b3I5Y09zaGlDbnNQRE1sN0lxb2Y2UGM5?=
 =?utf-8?B?ZE1aTXNFSUVEby9rN29HK1lMUCtUQmFGcS9vZ0xNekVmaVNlNU9GNUFPUnB5?=
 =?utf-8?B?SXhiWm1iWXFuazZYZm5Oa0k0NzFkWnhidXFldUpQQUJ4aHA4VEw2QUpMMXNm?=
 =?utf-8?B?dXNYdHdhL0JWUkJYWktYMERrS0puejl6VFNGbkxxR0VxRU4wSURkQVF6MXJu?=
 =?utf-8?B?MUNyUmRrK2FLUldIc2dIdEN0YU1Qb1dDbjN4Qk9NWWg0UWZhQVJVaDUzS25L?=
 =?utf-8?B?Z0d6Vm1nK2lLZk14MGp6aFZKblJQYTdDTnpKRmtCcExnbm1kUmJQbzV6Mjly?=
 =?utf-8?B?MFJiTGZjaCt1SDAyWGliVEZLUThDV1lQY2RnMDNiZWt2VVNZaGN5d2tSMGds?=
 =?utf-8?B?STBpQ2VkRFN3bmxTczF5eXJVR3N2V1BnaVZCTGFkQUs1cVQ4bVpBeWNvV0Vh?=
 =?utf-8?Q?GRQMI+spQzxGwtlQrSz8jkTEkPI?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?a0dzZUJteHBEWGs5NzRmWXVWK2tzTXhsb25mRlVqbzBZSngzTG51NjFUWkZY?=
 =?utf-8?B?TENQR29YSkVLZkZBdGJNYnFSb3ZnWE00WVRHMzN3S1diODZPajZiY0MrQ25Q?=
 =?utf-8?B?b1Z0Lyt3SGNLUXByWGRXNUFiZmhIMmJaeXpIVk1tb2Rxako4QmI0cGR3bXdW?=
 =?utf-8?B?TmVFSm5CZnVtOHpGbXIvWWQwMERDV1JhYkoyMWxqVnFKMllSVXk4aFpTOGJy?=
 =?utf-8?B?SDgrY2dGK29qa0lSK0lBR09SWE9XWEt1RTlhZFMxazM3dUJsZXRhM1JSdkVU?=
 =?utf-8?B?UVZxUndiczR2aVhYSG5aMG0wZTIwVUt1U2ZNRWVlNFZOYkZJdWlpSFM1eUVE?=
 =?utf-8?B?eU9PQjk2eFFscU1MTXZldFNUWVBxZDZYQ1J2MjhhemxKNmRQanVDWDgrUnNa?=
 =?utf-8?B?WllScFhkZnBXSUt3SE9IeE5Wd1kwMDBQOXJpT3pqN2ZyY3Y1cHB6djFMSTlV?=
 =?utf-8?B?SFZzeDg5MURJOFovTEhra3o1b1dQVFVHaW02bFV5MWFXUDRXWm9pUjJKY0pD?=
 =?utf-8?B?YWZCVDFDemxuRlFVMGlQSUU3MTFiOG5QaWd2SnYrcW1aUFY4Q1lPL3hCV2or?=
 =?utf-8?B?TldyKzJ1NVRuQ29wRVdEK09Pd1FQQks1VGorNU9IbEw4aTF4Y0RmT3psL2xM?=
 =?utf-8?B?NFl6OEo3a3cyRDI2dDBWVG9zOEs2aFIyN2x0NVVESGh4S1dxWjM0alJxb25J?=
 =?utf-8?B?SmF3clFOOEMvK0Z0M2VNU2F4R2diSFhwcUo2M2ZuN2g1d0c0RnEwV2VnNFNk?=
 =?utf-8?B?czY3YjFoUU5vWC9QeUppdzV4Y2JNd2Y5MGYxeXp2T3VjalRNTTNHQWhEdy9R?=
 =?utf-8?B?c3h1dnZVWm1vR3JFcTJKTU9GcTE1aFhvMzQwUjhvTG9ZNllMLzNkZHpLV2ZW?=
 =?utf-8?B?SlhwK2Zzd3lFQXFaeW1zaDlnZDlSRmlUVGl4YUdzaXRFaGRuZkh4TVNmV3lJ?=
 =?utf-8?B?V0NpZkN1ckVEbVVqR0tHMDRDSW5tcWZZZmFaa0pPeGJjVHhFTU9OYjZaamxz?=
 =?utf-8?B?Z0JWVU9wbHJadG12YnZ1dHdIVWVNWFZyNXhUSUFURU1SY0VkWDc2YU5NQUJL?=
 =?utf-8?B?dWR4V1BUMHFaZDl3NHpST3czZmZoNTUycUtQYmFheHhxZFRhQzlBMUpzVkJV?=
 =?utf-8?B?UHdyb2FZcXVZN2toRDlYbFVHSDJsWmVZUk1PK05LWGFFZWlhQ25EcFhBaEhS?=
 =?utf-8?B?VXNzWlI0T29YbTJIbGpVYllZS29VQjljRC9iWmhNaTVGbnNtYVdJREtVV3FZ?=
 =?utf-8?B?dG5qQjcwL2kyd3dKZktOcUxrUHVrRytvVjR2WENRTzVlbEYxUlc1ZlZaQURO?=
 =?utf-8?B?VTNleXZuYXBTVFoyMzNTblMxWW5Bdll5Z0pZY1Z1L2xuNDZqSEFpMmwvTGYx?=
 =?utf-8?B?TlZHbDZBV2FMR0o3ajJzK0M1dG95dmVXbEE5MTVmZGI5cUhaeTYyelhXZHdX?=
 =?utf-8?B?Qy9yVlNjS2FtVFJVc2FybUErSkRlS0V1UzRkaXlIazE3RDcyUXNxMWNnSXRy?=
 =?utf-8?B?a2ZuL0RoTUIzSFh6Ymx2Rk95cTk1VktDRGpSWnZXUTJ6WDkzNFJyZU1KanNV?=
 =?utf-8?B?clhWb3pJVGlBUkdDOURmbTVsK0M3TlFZUHltMDRIdi9SVzl0TWduSFZqUVlT?=
 =?utf-8?B?RTNHbjc0Z3piQXBUc3FDaXBEME9JTG5OaksyeHZBYTViNE9nQnFqVDgzcm5s?=
 =?utf-8?B?UGRmSUVtQjhBU3dobDh5VWNRRVNWWCt4V3RXdkphb3o0cWdnK2lHbWxZWjdn?=
 =?utf-8?B?LzltdVBTek5UM2xjQmRiUXgyblcrdjJyWHBLNG5jUHpkQS90N3k2UXVMY3Q4?=
 =?utf-8?B?RjdZbVZOa3M0Vy9VYXF3MytzVldWcFpBS3doS3Y0Y0ZnN3FLVjZpK0M5ZlRi?=
 =?utf-8?Q?YvdLEGlidIqW3?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <370DFB077D0F884391AF3DD7CD8497DC@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 56cd9616-9c3b-422b-aa3b-08df68b3cab3
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 09:35:51.9053
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3P194MB0618

T24gRnJpLCAyMDI3LTAxLTAxIGF0IDE3OjM0IC0wNTAwLCBUcm9uZCBNeWtsZWJ1c3Qgd3JvdGU6
DQo+IFdoYXQgbWFrZXMgeW91IHRoaW5rIHRoZXNlIGFyZSBidWdzPyBQbGVhc2UgZXhwbGFpbiB0
aGUgdXNlIGNhc2UgZm9yDQo+IHdoeSB5b3UgbWlnaHQgdHJ1c3QgdGhlIG5ldHdvcmsgY29ubmVj
dGlvbiB0byB0aGUgc2FtZSBzZXJ2ZXIgZm9yIG9uZQ0KPiBtb3VudHBvaW50LCBidXQgbm90IHRo
ZSBvdGhlci4NCg0KVGhlIHVzZSBjYXNlIGlzIGEgc2VydmVyIHRoYXQgcmVxdWlyZXMgVExTIGZv
ciBzb21lIG9mIGl0cyBleHBvcnRzLg0KeHBydHNlYz0gaXMgc2V0IHBlciBleHBvcnQgaW4gZXhw
b3J0cyg1KSwgc28gYW4gYWRtaW4gY2FuIHdyaXRlOg0KDQogIC9zcnYvcHViICAgKihybyxzZWM9
c3lzKQ0KICAvc3J2L2hvbWUgICoocncsc2VjPXN5cyx4cHJ0c2VjPXRsczptdGxzKQ0KDQpUaGUg
bmV0d29yayBpcyB0aGUgc2FtZSBmb3IgYm90aCwgYnV0IHRoZSBkYXRhIGRpZmZlcnMuIC9zcnYv
cHViIGhvbGRzDQpzb2Z0d2FyZSB0aGF0IGFueW9uZSBtYXkgcmVhZCwgYW5kIGl0IHN0YXlzIG9w
ZW4gdG8gY2xpZW50cyB0aGF0IGhhdmUgbm8NCnRsc2hkLiAvc3J2L2hvbWUgbXVzdCBiZSBlbmNy
eXB0ZWQuDQoNCkEgbWFpbmxpbmUgY2xpZW50IGNhbiBtb3VudCBlaXRoZXIgZXhwb3J0LCBidXQg
bm90IGJvdGggaW4gdGhpcyBvcmRlcjoNCg0KICAjIG1vdW50IC1vIHZlcnM9NC4yIHNlcnZlcjov
c3J2L3B1YiAvbW50L3B1Yg0KICAjIG1vdW50IC1vIHZlcnM9NC4yLHhwcnRzZWM9dGxzIHNlcnZl
cjovc3J2L2hvbWUgL21udC9ob21lDQogIG1vdW50Lm5mczogYWNjZXNzIGRlbmllZCBieSBzZXJ2
ZXIgd2hpbGUgbW91bnRpbmcgc2VydmVyOi9zcnYvaG9tZQ0KDQpUcnVua2luZyBkaXNjb3Zlcnkg
bW92ZXMgdGhlIHNlY29uZCBtb3VudCB0byB0aGUgcGxhaW4gY29ubmVjdGlvbiwgYW5kDQp0aGUg
c2VydmVyIHRoZW4gcmVmdXNlcyBpdC4gSSB0ZXN0ZWQgdGhpcyB0b2RheSB3aXRoIGtuZnNkLCB0
d2ljZSBlYWNoOg0KdGhlIFRMUyBleHBvcnQgbW91bnRzIHdoZW4gaXQgaXMgdGhlIG9ubHkgb25l
LCBmYWlscyBhZnRlciB0aGUgcGxhaW4NCm1vdW50LCBhbmQgd29ya3MgYWZ0ZXIgdGhlIHBsYWlu
IG1vdW50IHdpdGggdGhpcyBzZXJpZXMuDQoNCklmIHRoZSBzZXJ2ZXIgYWxsb3dzIFRMUyBidXQg
ZG9lcyBub3QgcmVxdWlyZSBpdCwgdGhlIHNlY29uZCBtb3VudA0Kc3VjY2VlZHMgYW5kIHNlbmRz
IGl0cyBkYXRhIGluIHRoZSBjbGVhci4gVGhhdCBpcyB3aHkgSSBjYWxsZWQgaXQgYSBidWcuDQpu
ZnMoNSkgZGVzY3JpYmVzIHhwcnRzZWM9IGFzIHByb3RlY3RpbmcgdHJhZmZpYyAib24gYmVoYWxm
IG9mIHRoaXMgbW91bnQNCnBvaW50IiwgYW5kIHNheXMgdGhlIG1vdW50IGZhaWxzIGlmIHRoZSBz
ZXJ2ZXIgZG9lcyBub3Qgc3VwcG9ydCBUTFMuIEhlcmUNCnRoZSBzZXJ2ZXIgc3VwcG9ydHMgaXQs
IHRoZSBtb3VudCBzdWNjZWVkcywgYW5kIHRoZXJlIGlzIG5vIG1lc3NhZ2UuDQoNCm5mc19tYXRj
aF9jbGllbnQoKSBhbHJlYWR5IGtlZXBzIG1vdW50cyB3aXRoIGRpZmZlcmVudCB4cHJ0c2VjIHNl
dHRpbmdzDQphcGFydC4gVHJ1bmtpbmcgZGlzY292ZXJ5IHJ1bnMgbGF0ZXIgYW5kIG1lcmdlcyB0
aGVtIGFnYWluLg0KDQpJZiB5b3Ugd291bGQgcmF0aGVyIG5vdCBzdXBwb3J0IGJvdGgga2luZHMg
b2YgbW91bnQgb24gb25lIGNsaWVudCwgYW4NCmVycm9yIGZyb20gdGhlIHNlY29uZCBtb3VudCB3
b3VsZCBhdCBsZWFzdCBtYWtlIHRoZSBwcm9ibGVtIHZpc2libGUuDQpQYXRjaCAyIGlzIG1lYW50
IHRvIGRvIHRoYXQsIGJ1dCBJIGhhdmUgbm90IHRlc3RlZCBpdCB3aXRob3V0IHBhdGNoIDEuDQpU
aGUgc2V0dXAgYWJvdmUgd291bGQgc3RpbGwgbm90IHdvcmsgdGhlbi4gV2hpY2ggd291bGQgeW91
IHByZWZlcj8NCg0KVGhpcyByZXBseSB3YXMgd3JpdHRlbiB3aXRoIHRoZSBoZWxwIG9mIGFuIEFJ
IGFzc2lzdGFudCAoQ2xhdWRlKSwgd2hpY2gNCmFsc28gcmFuIHRoZSB0ZXN0cy4NCg0KVGhhbmtz
LA0KSmFtZXMNCg==
