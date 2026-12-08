Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716524;
	b=xn+jmxnIF8ClecdTaFmNaTRhIUdmC5RXRJoBPaYfL24aegwo8U4xfiyuMNGWu25Ur9Pz
	 kKlLW+wRsr5ey/n9WHhJp3fR1byTK47PJnOLhUlu9t5Bzdgo9G41L65CorUi6zYj2X0+C
	 eIJR9ARPXev+8hGnlQqOcxPohgmRYMRRm6ulWD1MOMila5EHQzaEp8jx/5ZOOIBfwOqi7
	 mtERkLRxH4ydiXmS188FgLqt6zAxogi1opnFwWe/7Q7MlULFwsWfZuT/jhJtazzorEnO/
	 NRJNJAf52rVM9pmOk8nxrI/DrdjbW5/MLuVHiRth2tXCIVuP9qmSZKH5AlVkmbJFfHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716524;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dyUNZDqyUOx2r4LdDSUZqYTxILb+OJzDEHYn6qay4Xg=;
	b=IKpQUtcyfEUZjJUUX+1UZBf8YFZyItl4eEDwYnrNtIVjE+uu3XUC1Zp21sXuseuIreBB
	 Psi4CU9wqc1LkgT/2EcRgsgUPQg76Liqp4O7P98rFaYvwVhGzo7Vo9FLK76CRaP6H3qZz
	 JLygeT+/4+9J3jk3uylEQsxM+bzL0/thvt089d2QLFJT/f4SLQ6ln2+U11PR2nprvIfUH
	 /H0nuijHyN4/72olvWnZex2qYi9dYa/+0Yd6wb19AKNndtismsSlDfGc2dO4CXy+gfoMA
	 P2gOvZnGiapM8794fzkowR40DyU4xNTLE9P4wxQQvDqOOTyY0jwXH1BKCHJ54gMaW5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=oPyKYywb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.14
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011014.outbound.protection.outlook.com [52.103.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B84606A330;
	Tue,  8 Dec 2026 07:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B84606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=oPyKYywb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KNnec7Z+KiV1sm5qH60vTdB4kFEbcyeLNSN0TLp4Dn47c3NlFLvX7inYVZHJzH7v0uXASb1H4p/+CgG0DEeyfY1ouQluIvhOn61lcQ3znQMJZqUdU8emyD9U7pR+r+9PCzJDOP3/szaXQBkfUDw4MT2OBYu/R8LQwxi6GW+zt7fvP0y+8cIB0yGcYg66UkLefv2u5sV2A/2JwQclL25JQCtBer1Z4BzvWVD7MIdCnJJXYWsKvat0UsNlyvJ75D/OblV+7xZAJRvNF+Sdmadg35wd2+aUhc0lgVo0ncttJFAbZ59w+jQrTswZJs9K2fTYMMwQ7ZR6GhAyfRlLHvhdKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=dyUNZDqyUOx2r4LdDSUZqYTxILb+OJzDEHYn6qay4Xg=;
 b=rNh+WfMJhTGKTTj+TYbKmKRtII/ZdEuWTF1raMrxaNicpgJtZo2MEAdsHcW2TIqm0txoSliIgs3GfQJ1wg/xa83Fy4fR3vC7AX94S9UB8OtnYAPMUo0rbFn8deVwP68OjU4hDGu0IP1sFecOWA8XLOxeD6XsDHDN7Sbj6rrfNvjsKCzkxlQH6yEV/SwY6pBWOHqa4IdWs+R0zXt01mj28pscCWQhyaGCP9i3hKdnhoPe3ndTzhEXZoMda8qwRRQ8R50/6SLXP0swLy57GfRpcZpaMa5QQLVwlW4XQFkexuVAPLhg9fhk9O5O1gyupIFB0R7DEQ1PCZcu+2jyMKYR8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dyUNZDqyUOx2r4LdDSUZqYTxILb+OJzDEHYn6qay4Xg=;
 b=oPyKYywbSmz7Rx4E2TGi0InQ8NMiE3s4Eb0L01WBxh85AT5xm/wNGK+uUux048Hl2z4d8bW08/l208GXyqb05eTnWJZfqnFTha8P44Hs/NKRE7ZDXTJhfZ7uC2O4qhoar+f77yvnK6JSgtLJBbmsCbmiGBw7BbcrKKuXGxq+o/0DlM0mrXvYZoaZgN96+lmek61nT3cjGWeQWww/7O5v7CG3T7nv5nRK2IyzoLfi/+iNMGqdQ8qxcx3MACiKYDNEjL6vhcvfGIaNdk8pJMyXgRko8QXGiDFN5nAn3npSibjvUfsrCMHi0cRjragvcbJLhbn3VMPPn2KBoQXZYBrqbQ==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by CC6PR05MB673999.namprd05.prod.outlook.com (2603:10b6:170:208::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 07:55:20 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:55:20 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, NeilBrown
	<neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo
	<Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, Donald Hunter
	<donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>
CC: Lorenzo Bianconi <lorenzo@kernel.org>, "linux-nfs@vger.kernel.org"
	<linux-nfs@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] NFSD: reject negative thread counts in threads-set
Thread-Topic: [PATCH] NFSD: reject negative thread counts in threads-set
Thread-Index: AQHdhul4ibMp8M0kEEqenauOB4SirQ==
Date: Tue, 8 Dec 2026 07:55:20 +0000
Message-ID: <20261208075517.3737397-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|CC6PR05MB673999:EE_
x-ms-office365-filtering-correlation-id: 98b0b65b-7622-48c1-5d83-08df55009b79
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|4140399003|24021099003|31061999003|38102599003|19110799012|8060799015|8062599012|15080799012|12121999013|24121999003|22091999003|40105399003|53005399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?gDra6vuuf3x3T3O86ekZZ0mS1yg/N/vPFKSJKoQ4bLBJddjIXkoTM579Ki?=
 =?iso-8859-1?Q?9EaboPPF4OZ/A44SQpaMrKywaNpW7vvd3dk0xTp85XWKli8DqMlCY3nBsn?=
 =?iso-8859-1?Q?MgW5BKbBUOlPazigVLg7UbDKLngtgEBQ86bR8Vx/fzgrA0Dsvhr9rULy7+?=
 =?iso-8859-1?Q?i5qRIpXsCFfKQACdg9UQIC1vnVUqbYk/vkJiaYqor7579+nZJ7pH4PIRU5?=
 =?iso-8859-1?Q?AIENU5DpBWvbdmWqjtT+CTgysjmjgwl2pScdr8ptVM1f5y3ZutyFgOLsR8?=
 =?iso-8859-1?Q?qUFVy+TKnkHHF3p4I9TIxFsCe1PCxZaj2vrs+XTSszSjo4XhjCmWGro0xy?=
 =?iso-8859-1?Q?AOE2U27MaNUETD6XqUjSbwDdvQYMSVGc4o4RhoF/TRParTy9Nm03+QjNBS?=
 =?iso-8859-1?Q?p9gUL3HeqU7w6qYUsHevy2MIlqBizTBPvNdql9pbV5TyKnZINf03NKi2oJ?=
 =?iso-8859-1?Q?9I+hBCt+6Usid70D4/2/MnBX7ksoik0z669LkPDBy6ELeCRnaeBSau+ju8?=
 =?iso-8859-1?Q?f5eXry64UzW+dUoaRrFti21EpGII4FvPCgyBCf8FSNtT9OrqPyToRnsYDp?=
 =?iso-8859-1?Q?m7smlV/S0VPEkE969lLQTO9xYOP0YDKGrRWiXE8rdb2mtD7p9kn7ByuCgZ?=
 =?iso-8859-1?Q?quYZM+fA75CX0gN1DMnvxWYEW6zz3GhGZsilGNVU29wbS8L72MNocOnTnG?=
 =?iso-8859-1?Q?d30XQcy6JVc47Uio6ADC2D4p4MjrQVRLuG9kMOJvJ0bIKwWulMZpj8Y8pK?=
 =?iso-8859-1?Q?D36E4wB+9aHlCnm/nv23CgNt+2theW5BM8Sd2YtdD2dgVUdj3hzMfd326t?=
 =?iso-8859-1?Q?yfevGcpq2qhdYPnb9LtK5oS1wRLrO2ObXBOY39pFmPpF9qNQiWutdxB+Wb?=
 =?iso-8859-1?Q?tAjIbd+HQib6ibRueUl3cBfZTE13hxhun5L55Vmh6NDi5Wer/zGNxEFE+3?=
 =?iso-8859-1?Q?NPqU5us7biIL7bNJ3hiFsxUmF+2ox3F+T3ZYgHca3xbfOzZhmoIWx4ym9Q?=
 =?iso-8859-1?Q?YJ98AjTfsNuyYx6KXyya3j5+tSGx3w5yfyP5ypcKXEg3Y7OzO92PsxwDvG?=
 =?iso-8859-1?Q?x22w5NMeESEMZH9CfXXNYJrHkwkZlsOPMftgdy1oXrcFDHtATtRQK1KzWJ?=
 =?iso-8859-1?Q?nFZ5lQtQ=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?qhnKDVCO8jAAMijdT/IRiHjniIbtOjxZ1MlHvbybABeD13eLS07hthFBGa?=
 =?iso-8859-1?Q?oex9iTuREw7mbXVuKMLCeFyNUxj/603Y7TSAilIwU/A0HecsfBS7JBRhJB?=
 =?iso-8859-1?Q?X/M+Qphl5m/RvAwxb1vCnr3mAz/TE08ARut4ABNmODCh6otuaJbAZEtoax?=
 =?iso-8859-1?Q?4mev8zHMGdgIHiGyGMG1ZO2QX87qhxHpU2KE+TiaTjWp+YkYdaURNbtZ7z?=
 =?iso-8859-1?Q?n4z1Z4OpHQjCZsqbNs9z+QK8s8dr7VjIESTZJiTohCV/eEsTmg/Q/5u+eF?=
 =?iso-8859-1?Q?MRhtwUUSicqA65a5LxrVrKrfx1DBFiVEWEaSQypvbQPp1zX3nNqJTLFIj+?=
 =?iso-8859-1?Q?r5rEksM3NDhrF5Sez7qp1hyZrqU3rlzWWspEfL/CXyZd18oObJL8D/VZ+J?=
 =?iso-8859-1?Q?nS2Kl47ofxjH3ILgf510F0QaiFnXgT67wSrkeVbRonJcUSTtnVtQ74NG3l?=
 =?iso-8859-1?Q?grPN4f2PkfiCuQUNcFxiC8h9HX+/ewmoTA+3/DRYVySYriY7aUESEg5tv7?=
 =?iso-8859-1?Q?rJezAk0vWywCFfRAU9n/iPTtGvL05YbyUNeYrave5VYxixLDKoeK5ouIy6?=
 =?iso-8859-1?Q?8CSQYUNJz7kwe4plhdmZoDrG/MBGNWyTZdVpJEdP8dtAOeAEPDhviSmHc9?=
 =?iso-8859-1?Q?dUfvr+rFrGtvxgFqV3wIrflhv6tJ/Y8HRXISNJ70ngMO6pjCtwPtC7j4e4?=
 =?iso-8859-1?Q?cKRZMHImMjr/TO28lCmW0oBBAdnDivEZ0vIZE3QBKtxjUjmJC75l0/EGYo?=
 =?iso-8859-1?Q?GTYFpRDZPxpaBYYyV13GE2cer7gWZezS9CD1dyesut2uxmZRFef2HBnCMi?=
 =?iso-8859-1?Q?06CLksFj9rI4ldFCjMGRPOglPbC5t4nWjKy/C6oC9N/UtPnza5UlsYqCUM?=
 =?iso-8859-1?Q?I1oxCtWiK1Zakp5JLICAGn8+jVBjlftQrLcYUt460RkJag30DEv2g1zPYA?=
 =?iso-8859-1?Q?r2i9i914MVfCZ1gqUpgyjD6pRMxD5ZEi+f67+3QdNVD42S6hy0cE/YJfVT?=
 =?iso-8859-1?Q?EMo354Xx6MlmYzcMSXOwYA5KoxhARk59eKKIL+chgx6Zs6QM8zMO/58/XV?=
 =?iso-8859-1?Q?vVknNYry6nx21L0+kEnN/hDR6P3XIfXDtBHRa+ady1ugu5VhTqMSq3Q9MX?=
 =?iso-8859-1?Q?6iYn4psA1KKpdymrGP0IWgfyWEh2Pnh5CowtbRcRTsPFCDYRdOwLZe3dbZ?=
 =?iso-8859-1?Q?2L7jD8BgYdj9XcXttk5n3snJSd8hFiY1GNclis1B7oSOGmaSWGuU0G4uT0?=
 =?iso-8859-1?Q?ZfTB6SQOhHieRyb/L7f0kOZPfqOTcs7pFkQtsbniGXEKwQD5Rkd660nc2n?=
 =?iso-8859-1?Q?7MM+CGfQv7RxTRoHjOz4YlLH0ph+f0yZrlIpJ1/esXZDZto7x8WXMnEwBO?=
 =?iso-8859-1?Q?3QXTXENDh1tpmXI53wm7M430JsbdPR9nQu8Yqg6nLd6V2sIIOUwD92mXc3?=
 =?iso-8859-1?Q?l4+7FrtSVa9vM/Wg?=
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 98b0b65b-7622-48c1-5d83-08df55009b79
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:55:20.6269
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR05MB673999

NFSD_A_SERVER_THREADS is a u32, but nfsd_nl_threads_set_doit() stores=0A=
each value in an int array that is then passed to nfsd_svc(). A value=0A=
above INT_MAX becomes a negative thread count. The /proc/fs/nfsd/threads=0A=
and pool_threads interfaces reject negative counts, but the netlink=0A=
command has accepted them since it was added.=0A=
=0A=
Since commit 2c01f0cf324b ("sunrpc: remove special handling of NULL pool=0A=
from svc_start/stop_kthreads()"), svc_stop_kthreads() no longer checks=0A=
that the pool has a thread to stop. On a server with a single pool, if=0A=
threads-set is sent with 0xffffffff and min-threads is zero (the=0A=
default), svc_set_pool_threads() computes a delta of=0A=
-(sp_nrthreads + 1). svc_stop_kthreads() stops every thread in the pool=0A=
and then waits in TASK_IDLE for one more victim that does not exist.=0A=
The caller never returns and keeps holding the per-net nfsd_mutex, so=0A=
the server is left with no threads and later commands such as=0A=
threads-get in that network namespace block as well:=0A=
=0A=
  task:repro           state:I stack:26472 pid:91 ...=0A=
  Call Trace:=0A=
   __schedule+0x1bbd/0x4910=0A=
   schedule+0xe5/0x2d0=0A=
   bit_wait+0x15/0x120=0A=
   __wait_on_bit+0x65/0x180=0A=
   out_of_line_wait_on_bit+0xd9/0x110=0A=
   svc_set_pool_threads+0x215/0x260=0A=
   svc_set_num_threads+0x148/0x220=0A=
   nfsd_set_nrthreads+0x552/0x6c0=0A=
   nfsd_svc+0x5dd/0x960=0A=
   nfsd_nl_threads_set_doit+0x7de/0x14b0=0A=
   genl_family_rcv_msg_doit+0x209/0x2f0=0A=
   genl_rcv_msg+0x55c/0x800=0A=
   netlink_rcv_skb+0x158/0x420=0A=
   genl_rcv+0x28/0x40=0A=
   netlink_unicast+0x634/0x920=0A=
   netlink_sendmsg+0xa0a/0x1050=0A=
=0A=
nfsdctl passes negative counts through: it parses the "nfsdctl threads"=0A=
arguments and the threads=3D setting in nfs.conf, which nfs-server.service=
=0A=
uses through "nfsdctl autostart", with strtol() and sends the result as=0A=
a u32.=0A=
=0A=
Reject values above S32_MAX in the netlink policy, which matches what=0A=
the procfs interfaces already accept. Such requests now fail with=0A=
-ERANGE before the handler is called, and every non-negative count=0A=
behaves as before. threads-set requires CAP_NET_ADMIN, so only=0A=
privileged callers can trigger the hang.=0A=
=0A=
Fixes: 924f4fb003ba ("NFSD: convert write_threads to netlink command")=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
Tested in QEMU on nfsd-testing (02b8b9287718) with KASAN and lockdep,=0A=
using a small generic netlink program that does version-set (v4.0=0A=
only), listener-set (127.0.0.1:2049/tcp), then threads-set with a=0A=
single threads attribute, then threads-get:=0A=
=0A=
  value        unpatched                     patched=0A=
  0xffffffff   threads-set hangs as above,   -ERANGE, threads-get=0A=
               threads-get blocks            returns=0A=
  0x80000000   same hang                     -ERANGE, threads-get=0A=
                                             returns=0A=
  8            0, 8 nfsd threads started     same as unpatched=0A=
=0A=
I also ran threads-set 8 and then threads-set 0xffffffff in one boot.=0A=
Unpatched, all 8 threads were stopped before the hang; patched, the=0A=
second request got -ERANGE and the 8 threads kept running. I did not=0A=
run nfsdctl itself; the nfsdctl paths above are from reading nfs-utils=0A=
79770ef.=0A=
=0A=
All runs used a single pool (one NUMA node). With several pools the=0A=
count is split first, so each pool sees a different value; I have not=0A=
tested that case.=0A=
=0A=
The hang needs 2c01f0cf324b, which is in v7.0. Older kernels also=0A=
accept the negative value, but their svc_stop_kthreads() stops when no=0A=
pool has a thread left, so I don't expect the hang there. I have not=0A=
tested those kernels.=0A=
=0A=
I used S32_MAX rather than NFSD_MAXSERVS as the limit because larger=0A=
counts are accepted today (and capped when several pools are given),=0A=
and I didn't want to change that here.=0A=
=0A=
I didn't add a check to svc_stop_kthreads(). With a non-negative count,=0A=
a negative delta means the pool has more threads than requested, and a=0A=
thread that exits on its own has to take nfsd_mutex first, so a victim=0A=
is always there while the threads-set caller holds the mutex.=0A=
=0A=
 Documentation/netlink/specs/nfsd.yaml | 2 ++=0A=
 fs/nfsd/netlink.c                     | 7 ++++++-=0A=
 2 files changed, 8 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/Documentation/netlink/specs/nfsd.yaml b/Documentation/netlink/=
specs/nfsd.yaml=0A=
index 8b11bda24f8..1f88e93b2a8 100644=0A=
--- a/Documentation/netlink/specs/nfsd.yaml=0A=
+++ b/Documentation/netlink/specs/nfsd.yaml=0A=
@@ -137,6 +137,8 @@ attribute-sets:=0A=
         name: threads=0A=
         type: u32=0A=
         multi-attr: true=0A=
+        checks:=0A=
+          max: s32-max=0A=
       -=0A=
         name: gracetime=0A=
         type: u32=0A=
diff --git a/fs/nfsd/netlink.c b/fs/nfsd/netlink.c=0A=
index 0e60cab823e..aae556e34c9 100644=0A=
--- a/fs/nfsd/netlink.c=0A=
+++ b/fs/nfsd/netlink.c=0A=
@@ -12,6 +12,11 @@=0A=
 #include <uapi/linux/nfsd_netlink.h>=0A=
 #include <linux/nfsd/export.h>=0A=
 =0A=
+/* Integer value ranges */=0A=
+static const struct netlink_range_validation nfsd_a_server_threads_range =
=3D {=0A=
+	.max	=3D S32_MAX,=0A=
+};=0A=
+=0A=
 /* Common nested types */=0A=
 const struct nla_policy nfsd_auth_flavor_nl_policy[NFSD_A_AUTH_FLAVOR_FLAG=
S + 1] =3D {=0A=
 	[NFSD_A_AUTH_FLAVOR_PSEUDOFLAVOR] =3D { .type =3D NLA_U32, },=0A=
@@ -68,7 +73,7 @@ const struct nla_policy nfsd_version_nl_policy[NFSD_A_VER=
SION_ENABLED + 1] =3D {=0A=
 =0A=
 /* NFSD_CMD_THREADS_SET - do */=0A=
 static const struct nla_policy nfsd_threads_set_nl_policy[NFSD_A_SERVER_FH=
_KEY + 1] =3D {=0A=
-	[NFSD_A_SERVER_THREADS] =3D { .type =3D NLA_U32, },=0A=
+	[NFSD_A_SERVER_THREADS] =3D NLA_POLICY_FULL_RANGE(NLA_U32, &nfsd_a_server=
_threads_range),=0A=
 	[NFSD_A_SERVER_GRACETIME] =3D { .type =3D NLA_U32, },=0A=
 	[NFSD_A_SERVER_LEASETIME] =3D { .type =3D NLA_U32, },=0A=
 	[NFSD_A_SERVER_SCOPE] =3D { .type =3D NLA_NUL_STRING, },=0A=
=0A=
base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21=0A=
-- =0A=
2.43.0=0A=
=0A=
