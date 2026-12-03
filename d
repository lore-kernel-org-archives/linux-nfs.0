Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144911;
	b=NprfJbs5+KtoDS30F7Lwq5rwCaaZ6NSklzwrxhbzYBlTxWh5LzJwlQKEnKMmNPlFS5kQ
	 O/MIDJvvsX4lbR5oT0NIIMgNnjX40VKMo7VnW4mU9WJRTlNy+iFkM6qOoL5bKTyNXvNGq
	 EEAJx6ts4zdgoqnYrdcnOUdTIlLCuQCmvcoQimBnFfoqYUXDIpLLRVKr6hAD3jsyyMbJG
	 r5eQNCElH5VoMyRfD0assHX4mLUr+vR79ta+qaijxCe9Ikxn1fPxiznYLHwxVWFJF1xxM
	 VNNEJYzaNvMawVrou37ViMcrazCB+tveDHQUCMzC4CtAIU+gSqSOjZxEbDMBkmKn7Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144911;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=wa5yMqTfDxeyFUObGvNqBoaTTwohv4gFrJTUWHtdLTE=;
	b=Fmjb0fqWJT0VDihcc4vo9YamZQRRigh/syTOsGRC2Zs3PzDL/kK6jRQRCrZrE9qKhbrD
	 +4okeNvQrUtehEYG/6DNNis8hv7OwBbHutUJVxmROmdXKO1DAVfIF6v6YjThXSTzSlmDX
	 wFjPvq7oMRHfjnXNaGvN2nVH7IkCpyQrIjZZnWcIXAccyDfcODhjW6hOcWHI3rqNGmvWY
	 c4dn4nV41X9rFdkcaRzd6Qq9uvxA296PHuTppvXvdisO29HBhBfuNa1YVZD1dhqzBeSdo
	 pTmdmJQBAAqlDPsXttZGsqItrc9MMoZi//KgPjySTATGCRytHuKAMflvtWHC9UtQYDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=saatchi.fr;
	spf=pass smtp.mailfrom=saatchi.fr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.65
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012065.outbound.protection.outlook.com [40.93.195.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A2F606A680
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 17:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A2F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=saatchi.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=saatchi.fr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=khLMPDtOl4F0TotJ+8d8rI4DJ0Cvg1vsfuTC+2tUTtdz4XQzGHM3jA+stw/HSfC0q+rF86Mc7EmWzEsSwxM4xy4Ky4aMOiIddsjNQ7gBzT0ot1n9zRV50bQikZMiSlDXcWmHTm5UfrAzdf2uPBC5AV26iMwPCeo0aiaKPelKg0I/I6DAv1zsqZBRDMEwWehy+HLLiw0CJISi+/TieLDx17pWCAxlAYe7jJFfQIzMQAKb8rl2wSQEOb9SW0cpQ39BX+FjNU9mGJMsxcmKW+O1Tlg2IaW1hrbTWnSEtS0bMUCARlY/xbyfylFO7JhPPsr4gvjNxsT37uQaZYwNUD7SKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wa5yMqTfDxeyFUObGvNqBoaTTwohv4gFrJTUWHtdLTE=;
 b=WUwMjqXHbRbj069DwPKATCgzv+FIJeeTSAfVmLJJL3Vu93poUOBKAQpJuwv20wPlEyxareUAnjaCHLdBwdk6tUWSsJZpE/aH7Bfi7jLlq+lpugp4N1yPeI20eDJOP37bapb82fpiegxFG6qe48sIvmsXzDRoUmffm9Ipu2hMAO7WJa/b7P3yL4xdO71THA1jDWFz7svgJcMNZq8KrGd0BugiU1u7Tc6Ec5JaI4opwQszMMfYrIi1Z8XvtKs1ssnw01UPN34o7XXq0xYjkSAWEqBn+BWGAGw80A68CbNCSwMmVAsIAO5n6HzNIvl9ugw+/VrZV16GJiiGqCHe3t7EFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=saatchi.fr; dmarc=pass action=none header.from=saatchi.fr;
 dkim=pass header.d=saatchi.fr; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=saatchi.fr;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wa5yMqTfDxeyFUObGvNqBoaTTwohv4gFrJTUWHtdLTE=;
 b=sn6PpgVRFSiMPo36qGarMzkUCYfV6q84+IxSat2hscmhI5mN0TZntd1EW/Bl54TyTmLtPr24Pv1cv3bD4KJ102q3K9LgbiStjGo8Qo4dxTAdPnTvt4WRckoYCKTruU7UZnhADHeaF04WzZkBaUZAPl8/nbAPaNvrknpDPUP2LrtSbxjghWNeghR1H9Qmn+Y2DVe/ftSYRN20T7hrgWM4cTQdGiVMbYpzfwwJ5Z9STNBeNVCkbKjZn0M0Kii3/LfkcimoKoppZeCaIsKpeOQtAH5YML+GZVUX61MD2zvVufqg4Pha3tU8HCe0dravERfX6J31nUPREQ+i1XIib/Soyg==
Received: from SADPR02MB574770.namprd02.prod.outlook.com
 (2603:10b6:802:109::13) by DSWPR02MB11396.namprd02.prod.outlook.com
 (2603:10b6:8:355::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 17:08:27 +0000
Received: from SADPR02MB574770.namprd02.prod.outlook.com
 ([fe80::aa4c:2f0d:2e0c:167f]) by SADPR02MB574770.namprd02.prod.outlook.com
 ([fe80::aa4c:2f0d:2e0c:167f%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 17:08:26 +0000
From: Julien Leclerc <julien.leclerc@saatchi.fr>
To: Jeff Layton <jlayton@kernel.org>, "linux-nfs@vger.kernel.org"
	<linux-nfs@vger.kernel.org>
CC: Chuck Lever <chuck.lever@oracle.com>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>, "1153524@bugs.debian.org"
	<1153524@bugs.debian.org>
Subject: RE: [REGRESSION] nfsd: blocking NFSv4.2 LOCK never woken by
 CB_NOTIFY_LOCK since 6.12, cross-client waiters stall 30 s
Thread-Topic: [REGRESSION] nfsd: blocking NFSv4.2 LOCK never woken by
 CB_NOTIFY_LOCK since 6.12, cross-client waiters stall 30 s
Thread-Index: AQHdgXmnyIijsmaKck6EFOXlnhfKxLdINzwAgAAywNM=
Date: Tue, 1 Dec 2026 17:08:26 +0000
Message-ID:
 <SADPR02MB574770B2C27CA5277D9878958CE84D2@SADPR02MB574770.namprd02.prod.outlook.com>
References:
 <SADPR02MB57477008DD7FC05578586D9C93E84D2@SADPR02MB574770.namprd02.prod.outlook.com>
 <28b95155ac40f5435eb94f206ff1e35111ce481a.camel@kernel.org>
In-Reply-To: <28b95155ac40f5435eb94f206ff1e35111ce481a.camel@kernel.org>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_Enabled=True;MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_SiteId=d52c9ea1-7c21-47b1-82a3-33a74b1f74b8;MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_SetDate=2026-12-01T17:08:26.693Z;MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_Name=Internal
 (Employees and Authorized Third
 Parties);MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_ContentBits=1;MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=saatchi.fr;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SADPR02MB574770:EE_|DSWPR02MB11396:EE_
x-ms-office365-filtering-correlation-id: 39ae277d-1e88-45ec-9655-08df4fcdb727
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|38070700021|56012099006|10067099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261102130727099003|261009223027099003|18002099003|22082099003|11063799006|5023799004|4143699003|6133799003;
x-microsoft-antispam-message-info:
 Rgtx27xNRO/qZWE259j42OlM8hBQObbIZoqLuXR8VRCslkEcl/aAKVaTgJO+N/6OEJTKI4VhvMEKyWwTdYl7QcBjmTegiZrnwsNHk835NA97q9TH4ejUe48nP7r4pqzy7SjlDAOaKGD4HTaDJCtW0R+yu0/eVjNC6B+k3glmi1ztF0W+mXjANdm0Y6uYTNbMn5EVcUoLVkrOkM9wqBqpUVzlKUyvnxHpg0I+fOYskA7upxMIPEGolzPXqhc7QBBJdaPYhGRHvRnmBsp8VonkV6Qc2H/pWtVGffe3OPfR/KA8FuT4E0kDP7DTw/4vIJvPKVd5Sv3GrBg/3TdEx8qvP34U5k57PEDUbORpP3G4L1wOIdZ5YEWxPfIMuFGcLY4mXSEsXvmqhv0AUxqb4lmr+2B6nJUja3pr9+n3zQnuifrnfEuCCsWaWG3cNWauayq8nuDSmuAm7rJSFCTzRqW2dsnl1igVshYaQsXdS4r2MhzhOxsneXFn7EEBy4JtyaMc6dDm9nosOrDvHltTfkT10GOxpjbBHv5FJdbuTInteYToDvWGjvvTOjo3vdVxe1ZrfuIbPx0McA8BLyIo+Y5jSUkFx22hYS8f7PF/NobqS++Ojr3F3GPv6LUzN1EgC1anCbI/diXghtkex9AD8rVLE+wHusJrpH6w7aa/vrCACS4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SADPR02MB574770.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(38070700021)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261102130727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?4tkF7IFezUCIi2gwdWfglzr0A/CWdQMDsFwvMHxGPfArggYX7O+uNn5V64?=
 =?iso-8859-1?Q?JUG22FizkB5jZffV5HURoIMuxrtkm+I9TuS1tBRfMNODv9KvKXMqVJxi5k?=
 =?iso-8859-1?Q?ca/rM2hlBg5ZBsQaHcV3zLD9LqB4S0py0Ia7mJPiAEjFR9S8YTWB75Sjzi?=
 =?iso-8859-1?Q?9qJbjX+NPShQUYx1GfV3vn9hDdtS0m+8Rw3z3wn8OkjRaBiOT6McQ/DnBc?=
 =?iso-8859-1?Q?SY7XtQpTLzLyt76aL2qN1j+8Nd/7C9CW0yxdZzF2NH2MIl5QwTZrSifuJq?=
 =?iso-8859-1?Q?B6++hHhxhF5LIDWB99lx5fgDE8+d9eXQDWZRygIfwTQiY9LqKnsoZwZDWI?=
 =?iso-8859-1?Q?nCZKKe58deRVcHOEG9CnmnjBDUQ+zVXEhx02qbhN35sHqOztB176f66ebJ?=
 =?iso-8859-1?Q?U03toCUf6m5wx4wg2p5ZAvJlc7P+iNFXygrgozD6BRhdPk0BsvFy7OBX5A?=
 =?iso-8859-1?Q?1Y0TlJqstdArq/GRU4wGJp3HxQLFa67yLruoHufnIbFp+dtM+USIzYTPzB?=
 =?iso-8859-1?Q?TC5R3/4JZ5c3lvSLG7qjFjgbPHUwEblJ/gdoDmNA8DE8RzLp1HF3LXUVIa?=
 =?iso-8859-1?Q?13lr0jKrtU/ZseRCuJk2IjukK97R4IKqoYdoQXIQ3gEABlKDj+Zl0tNPYU?=
 =?iso-8859-1?Q?ywv4Q/dUZFnztjzz57xFQ++pMdAZS2Rxm0BwURb8NFdiwlVxaojMhr54lj?=
 =?iso-8859-1?Q?nBXl3SJxVPDixcoIYhSE8YlOIPjFm9D8DgOY/J2cWeF3A3WMJP1xph6/Ts?=
 =?iso-8859-1?Q?DFQUqAFMY4LC7/H/tIJLVv+yTPEb6EeVVpfCR6ypNz/DUspLQI+wZRjsxA?=
 =?iso-8859-1?Q?dI8e9wEkY3hn0p0NDRq5ESIAZkRm9CdpiN84osCDP+tHmVkZT9bAoSqWPJ?=
 =?iso-8859-1?Q?FSUSwhazUgzdYt7dBUQWlSx0+tnPW8RV6MqU5da1jxPgiqqAYIMPrANmhw?=
 =?iso-8859-1?Q?0wQJ6unLA0uWFbZZlHA15nB7CeiNB76RqEDC7iCQ4mQLm/8Zo7p6ldLKob?=
 =?iso-8859-1?Q?0axQRKfL3pqXroktdNX/l+OndvFcYZW6Yg5wDKxgZ/P5VU99eiEAFNzw47?=
 =?iso-8859-1?Q?KEOXG8W3Qo+4q0WrIro4tPUfS8S5aPne7HxMfxsJ028zT33cUya0iBJ/7H?=
 =?iso-8859-1?Q?uz36OJ2oAVTTD6e6hJMD9UoOannrXsnY6AhHwSNpPT7+6oXCSN6gGB83Ni?=
 =?iso-8859-1?Q?N5KHiGMPsOt36eHTlltG+A0F3v1895m9H0kk/TpO82K/1QI83XsvT4Zz2E?=
 =?iso-8859-1?Q?RM8nDFqtbWyO/JUPTk7+w83JmXSF7MoIvlI24zC/Qd3xAqygW4dGnVXSAx?=
 =?iso-8859-1?Q?FUxCWyS8oQ1v2PvAiY5yQcP+G6wpARb1xa6lxPVejKZ7hzyjInqhkM+yS1?=
 =?iso-8859-1?Q?S8GzeQiNBN6oJkVwPSB+l1aRtunjaOV+cb9aOnJUdEABYuJnO6gCyvnhcO?=
 =?iso-8859-1?Q?PNjuLvB5r9gEqBBv7TaV+IVLXtcEdtsjV2BijPAtpNvpccP2hIEDBYnBY5?=
 =?iso-8859-1?Q?e6a0q3t+XjWUUggSbZYpOzl/bI8vqi3zSlUpeWA6+l3o51re2c+lx+2UBC?=
 =?iso-8859-1?Q?pOwSD96I9cA7lA+35yTadh7JFec43r7hGNC81NyxGSnA1cikCwuEqk/ljK?=
 =?iso-8859-1?Q?nuelvWBizdRyczM6jicnY6mqfkEYIDuE8N9OSF+t3RYOTKpoEVLCJhiwNC?=
 =?iso-8859-1?Q?3vjRJA0xUaFGeNXT9EJwQNyzDUqSmaHNS/ZAW7CyZGPOWyTan00rM6mnyt?=
 =?iso-8859-1?Q?IWBczIWbIjHRULq7+JHWq3JIUbUTket9LnfrRuJ6MD3aO6e3fHsk8v6BfQ?=
 =?iso-8859-1?Q?UKYuv1GDFA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: saatchi.fr
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SADPR02MB574770.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39ae277d-1e88-45ec-9655-08df4fcdb727
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 17:08:26.9326
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d52c9ea1-7c21-47b1-82a3-33a74b1f74b8
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: f1DpDhx3CMGUj5AW2r8ceRicwdyYcUgIjhH7RD6LCpnaS9f2Ts+D8AfR6f5xeMgeWNnSgWI+jq6kv3JgTHBokREr3fTT8tJ0Q7gehfRH7OE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR02MB11396

Hi Jeff,

Thanks for digging into this so quickly. Your explanation matches
everything we saw in the traces.

I tested the four commits on top of v6.12.118, resolving the fs.h
conflict the same way (FOP_ASYNC_LOCK as (1 << 6)), on a separate test
setup:

- Server: Debian 13, x86_64, v6.12.118 + the 4 commits, built with the
  config of the Debian 6.12.118 kernel; export on ext4 with the same
  options as our production server.
- Clients: two Debian 13 hosts (Debian 6.12.118), mounted with
  vers=3D4.2.
- Test: client A holds an exclusive flock for 4 s, client B asks for
  it 1 s later with flock -w 60.

Debian 6.12.118 on the server (unpatched):

  A holds, B waits:   31.32 s, 31.37 s
  B holds, A waits:   30.64 s
  A holds, A waits:    3.59 s (same client, control)

v6.12.118 + the 4 commits on the server:

  A holds, B waits:    3.16 s, 3.04 s, 2.98 s, 3.17 s
  B holds, A waits:    2.99 s, 2.96 s
  A holds, A waits:    2.98 s, 2.98 s (same client, control)

The waiter now gets the lock as soon as it is released (the remaining
~3 s is the holder's sleep). With the nfsd tracepoints enabled, the
LOCKU is followed by nfsd_cb_notify_lock and nfsd_cb_queue for the
waiting client, then nfsd_cb_notify_lock_done. A non-blocking request
(flock -n) still fails immediately.

Tested-by: Julien Leclerc <julien.leclerc@saatchi.fr>

Thanks again for the quick backport.


Julien Leclerc
Directeur technique
Saatchi&Saatchi





________________________________________
De : Jeff Layton <jlayton@kernel.org>
Envoy=E9 : mardi 1 d=E9cembre 2026 15:06
=C0 : Julien Leclerc; linux-nfs@vger.kernel.org
Cc : Chuck Lever; regressions@lists.linux.dev; 1153524@bugs.debian.org
Objet : Re: [REGRESSION] nfsd: blocking NFSv4.2 LOCK never woken by CB_NOTI=
FY_LOCK since 6.12, cross-client waiters stall 30 s

External to the Groupe / en provenance de l'ext=E9rieur du Groupe


On Tue, 2026-12-01 at 09:56 +0000, Julien Leclerc wrote:
> Hello,
>
> Since our NFS server moved from the 6.1 kernel to 6.12, blocking locks
> taken by two different NFSv4.2 clients are no longer woken up when the
> holder releases them. The waiting client only gets the lock after its
> 30 s back-off (NFS4_LOCK_MAXTIMEOUT). I reported this to Debian three
> weeks ago (https://bugs.debian.org/1153524, in Cc). It still reproduces
> with the latest 6.12 stable update, so I am bringing it here.
>
> Versions (server side, Debian kernels)
>
> Last known good:  6.1.0-54-amd64 (bookworm)
> First known bad:  6.12.115-1 (trixie)
> Still bad:        6.12.116-1, 6.12.118-1
> Mainline:         not tested
>
> The clients ran 6.12 for three months before the server upgrade, and
> cross-client locking worked during that time. Nothing changed on the
> clients when the stalls started, so the regression is on the server.
>
> Setup
>
> - Server: Debian 13, nfs-kernel-server 1:2.8.3-1, export on ext4 over
> md RAID1, options sync,wdelay,hide,no_subtree_check,sec=3Dsys,rw,
> secure,root_squash,no_all_squash.
> - Clients: two Debian 13 hosts, same kernel as the server, mounted with
> vers=3D4.2 (local_lock=3Dnone).
>
> Reproducer
>
> client A:               flock -x /mnt/share/testfile sleep 2
> client B, 1 s later:    time flock -x -w 60 /mnt/share/testfile true
>
> Results on 6.12.118 (server and clients), 2026-12-01:
>
> A holds, B waits:       30.55 s, then 30.65 s
> B holds, A waits:       31.93 s
> A holds, A waits:       0.54 s (same client, control)
>
> Server-side traces (6.12.115, same test, kernel tracepoints)
>
> - The blocking LOCK from client B (WRITEW_LT) reaches nfsd, but the
> lock is set without FL_SLEEP: posix_lock_inode shows
> fl_flags=3DFL_POSIX only. nfsd treats it as non-blocking, returns
> NFS4ERR_DENIED and records no blocked lock.
> - When client A releases the lock (OP_LOCKU), there is no
> nfsd_cb_queue or nfsd_cb_notify_lock event: CB_NOTIFY_LOCK is never
> sent.
> - The client behaves as designed: it waits for the callback up to the
> 30 s cap, then retries. Two LOCK attempts in total, at t0 and t0+31 s.
>
> I noticed a recent nfsd series that fixes the FL_SLEEP test in
> nfsd4_lock (introduced by 7e64c5bc497c), but for the opposite case,
> FL_SLEEP wrongly set on non-blocking locks. This may be the mirror
> case; I have not confirmed the root cause.
>
> Impact: any application that serialises on files shared between NFS
> clients stalls for 30 s per contended lock. For us it was PHP file
> sessions on a two-node web front, which caused gateway timeouts. We
> have a workaround in place, but other shared directories are still
> exposed.
>
> The affected server is in production, so I cannot easily boot a
> mainline kernel on it. I can test patches on the Debian 6.12 kernel,
> collect more traces, or try to reproduce on a separate test setup if
> that would help.
>
> #regzbot introduced: v6.1..v6.12
>
> Best regards,
>
> Julien Leclerc
>
> Directeur technique
> Saatchi&Saatchi
>
> 145 rue de Courcelles
> 75017 Paris
> (+33) 6 62 83 71 93
>
> julien.leclerc@saatchi.fr
>
> www.saatchi.fr
>
>

Thanks for the detailed report. The traces pointed straight at the
problem.

In v6.12.y, nfsd4_lock() sets FL_SLEEP on a blocking LOCK from an
NFSv4.1+ client, then clears it again unless the exported filesystem
sets EXPORT_OP_ASYNC_LOCK:

        if (!exportfs_lock_op_is_async(sb->s_export_op))
                flags &=3D ~FL_SLEEP;

Only gfs2 and ocfs2 set EXPORT_OP_ASYNC_LOCK. On ext4, every blocking
LOCK reaches vfs_lock_file() as a plain FL_POSIX request. NFSD does
not queue an nfsd4_blocked_lock for it, and posix_lock_inode() does
not add a waiter to the conflicting lock. The LOCKU from the other
client then has no waiter to wake, so NFSD never sends CB_NOTIFY_LOCK.

v6.1 tested f_op->lock instead. ext4 has no ->lock method, so FL_SLEEP
stayed set. The check changed in v6.7 with:

  2dd10de8e6bc ("lockd: introduce safe async lock op")

Ben Coddington's series fixed the check in v6.13. None of it went to
6.12.y:

  8cf9a01edc21 ("fs: Introduce FOP_ASYNC_LOCK")
  2253ab99f2e9 ("gfs2/ocfs2: set FOP_ASYNC_LOCK")
  7e64c5bc497c ("NLM/NFSD: Fix lock notifications for async-capable
filesystems")

The recent patch you noticed is 246a90a5109b ("nfsd: fix FL_SLEEP
being set unconditionally for all LOCK types"). It fixes a bug that
7e64c5bc497c introduced, so it needs to be backported along with the
other three.

All four commits apply to v6.12.118 with one trivial conflict in
include/linux/fs.h. v6.12 already defines FOP_UNSIGNED_OFFSET as bit
5, so FOP_ASYNC_LOCK goes in as (1 << 6), its value in v6.13. I've
only compile-tested the result. Could you try it on your test setup?

A Tested-by from you would help the case for taking the series into
6.12.y.

#regzbot introduced: 2dd10de8e6bc
--
Jeff Layton <jlayton@kernel.org>




------------------------------------------------------------------------
Disclaimer The information in this email and any attachments may contain pr=
oprietary and confidential information that is intended for the addressee(s=
) only. If you are not the intended recipient, you are hereby notified that=
 any disclosure, copying, distribution, retention or use of the contents of=
 this information is prohibited. When addressed to our clients or vendors, =
any information contained in this e-mail or any attachments is subject to t=
he terms and conditions in any governing contract. If you have received thi=
s e-mail in error, please immediately contact the sender and delete the e-m=
ail.
