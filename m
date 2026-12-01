Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123608;
	b=vO3fEhb9HaGog1d5xLyYkqim5AqL4fTu0s4wf5Gij3/Dz7wb1klHjy3vSKFNlV+9CKrQ
	 JULN6F2AJ921KAWYbQzba1sBEcq9ZsQZeIpvWzp3DktuJv3gzgEnkpAl89jnFZWEz85AW
	 wQO7BfVKQzcnRMlTj4Mh8z8S9g0JFfuFlyjtH9jhl+GZBt7RPXZfcpWMuDVrrJ2c2PPxK
	 tmB7KF9+w+qOqlLRNY0GEMndmVQq6rs57STpxVYcz6+KMXdeCAvY1PctW6Bh1PEGfDvnc
	 uJeJZjiRBxTPwT6aKHTMu1q7m1Uo3YDZVbMj7NImTF3UsqbpwzQO1rb4uxHMWFIp3PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123608;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=UXD1qYOG/hvM5BmYjMLG2SV5hsu0i0ench/ZB8buGfw=;
	b=uk83NRko3zwIsc7LV8SIMKRpqg8rvR+JLVbPYAtU1gOE7o9dprMjuryH2X0u5jCfYM7W
	 xLZHBGp4TCftWRm7hLdv9+/fDu4Jbj6S+1q/Uf7MKBc9cUS72ZrqVMpguwnnNJH/jaGa+
	 6zbV36lmyNDTR54vkJAdMj8HqwdsqUc2i0S697QTP9zCCbX1RyMBupmZujx6v6v6kyzme
	 ojyJX46CRCCDtZIkfatg+tX6Jyguz6+PQ5iL51iQXAkhENfJlrpJ31o48CUYXlgSu5zAS
	 JVH+LHxC0RF3WwigOmURD06oNwTBnvCR4GBra5xkELi2BRk10wwvsu16Cap6WB6vaDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iBU17Rmn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.9
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010009.outbound.protection.outlook.com [52.101.201.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B05E606A68E;
	Tue,  1 Dec 2026 11:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B05E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iBU17Rmn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JxJNyq0IU116ru0HNeYq4OAkeFtynjVF7ZP1siWKkv4XSmBef8cu2gHUO9RQV8AWWgt8oQVzqDFIZ9OmyoKnHkbqY3P9JnpTzieeueqvWAiy3q3n8BWhou7hu0mLo5LqGaMX6lo/Ph2T/LBprxrrn32rB/Gw3ceUVFoQq9NewEZxYgoJsrLrep6Ncj31wVOxJavrRDCz+/CUKoMcf0QsF/C8JW4u92TF7gCH5SB5vWwodDxg74MJNYRMikc9sy8Mj07+MskELqhGwnofQG9MVe0shx8p9dCinsMmkiTTkbwWYVW70Dp9lULW16tRIewd/wc64IErTKzW7WJsHyzWaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UXD1qYOG/hvM5BmYjMLG2SV5hsu0i0ench/ZB8buGfw=;
 b=lAubmTBmb8aNUFvRKq+QQDMlwBD0fOfwyRG3DRi9pRBoLGlMsfyoAjbbLJI3FmmpI5aMxn5sw3arZhz9Yo/iuuRBY5Ty25APz8ir3G0dluuSQ+tVCTzC2+k45k0tQrN+g2Igk35ZXbc3mXJz5U5nmHFEJuzWtQqowLboGFwLs15uc5RtCQ+kl8V17HdHC3ZZzEz+iD3UxiRA0v0PFgwpv8uhUW9FMrY6Dvmvv5ppRsn9G//0u7P0XQ0AYGm7KURGgarYfIOzdAfS/K9VlobUkwCObedarQH+BO4Dp+kAO1rKhZZb5+S9sZuC55z9GIJAIkpjW3F3FRvJYCor3WGqrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UXD1qYOG/hvM5BmYjMLG2SV5hsu0i0ench/ZB8buGfw=;
 b=iBU17RmnKJVJVDWYQvGyipC+KvaX85ipJwB9qFoWz59VEI0mPCD/V5Ud7l0IQhYXBjAZRDgwL1y4nbSoesupE9FAZAH8s/HbhWrzFss/uwNa98iNR3qXbj32NKOv0n2b5Nk2s01O3fhUcyarXSk8PoRtWnKHTfEarMTwPKP/DAHExr5M3HAkTq6RFLGBXQdUmc6OTP8FgbuPLBrz4r488fXfdbIfbDtlWlfKJlteYD3qCxKU1Cy+Vx18KiMnZh59FJQ2NxMvGlkWHmjmbuG8eVSexhAb0bOQMLeU5TaQDejOLEPewTl0k7DUyAq68c5BgaU3S+zLSJ5xhLtlpYNQrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by CY8PR12MB7242.namprd12.prod.outlook.com
 (2603:10b6:930:59::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 11:13:10 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 11:13:10 +0000
Message-ID: <2efb7f39-7ff5-4efe-9a97-5e9c9d360b87@nvidia.com>
Date: Tue, 1 Dec 2026 13:12:50 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v4 01/16] ipv4: introduce CONFIG_IPV4 to decouple
 the IPv4 stack
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, Chuck Lever <cel@kernel.org>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Zhu Yanjun <zyjzyj2000@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Elad Nachman <eladv6@gmail.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Jiri Pirko <jiri@resnulli.us>, Alex Austin <alex.austin@amd.com>,
 Andy Moreton <andy.moreton@amd.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Arend van Spriel <arend.vanspriel@broadcom.com>,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Alexandra Winter
 <wintera@linux.ibm.com>, Aswin Karuvally <aswin@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, Varun Prakash <varun@chelsio.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, Willem de Bruijn <willemb@google.com>,
 Marek Lindner <marek.lindner@mailbox.org>,
 Simon Wunderlich <sw@simonwunderlich.de>,
 Antonio Quartulli <antonio@mandelbit.com>,
 Sven Eckelmann <sven@narfation.org>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, Matthieu Baerts <matttbe@kernel.org>,
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 Julian Anastasov <ja@ssi.bg>, Allison Henderson <achender@kernel.org>,
 Jamal Hadi Salim <jhs@mojatatu.com>,
 Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Xin Long <lucien.xin@gmail.com>, "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond
 <sidraya@linux.ibm.com>, Mahanta Jambigi <mjambigi@linux.ibm.com>,
 Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
 Jon Maloy <jmaloy@redhat.com>, Tung Quang Nguyen
 <tung.quang.nguyen@est.tech>, Steffen Klassert
 <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Qingfang Deng <qingfang.deng@linux.dev>, Julian Braha
 <julianbraha@gmail.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Eric Biggers <ebiggers@kernel.org>, David Disseldorp <ddiss@suse.de>,
 Ard Biesheuvel <ardb@kernel.org>,
 Lukas Prause <lukas.prause@ikt.uni-hannover.de>,
 Tim Fuechsel <t.fuechsel@gmx.de>, Kuniyuki Iwashima <kuniyu@google.com>,
 Martin KaFai Lau <martin.lau@kernel.org>, Amery Hung <ameryhung@gmail.com>,
 Alyssa Ross <hi@alyssa.is>, linux-rdma@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-net-drivers@amd.com,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-wireless@vger.kernel.org,
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com,
 linux-nvme@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-afs@lists.infradead.org,
 linux-nfs@vger.kernel.org, b.a.t.m.a.n@lists.open-mesh.org,
 bridge@lists.linux.dev, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, mptcp@lists.linux.dev, lvs-devel@vger.kernel.org,
 rds-devel@oss.oracle.com, linux-sctp@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, ipsec@lists.linux.dev,
 linux-security-module@vger.kernel.org
References: <20261127171824.27362-1-fmancera@suse.de>
 <20261127171824.27362-2-fmancera@suse.de>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261127171824.27362-2-fmancera@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::20) To IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|CY8PR12MB7242:EE_
X-MS-Office365-Filtering-Correlation-Id: e842174e-6eff-438b-6895-08df4f9c1528
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|4143699003|18002099003|22082099003|3023799007|56012099006|10067099003|11063799006|261022075727099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	qHIx/wI9zETiEUpXLjbgxsmNjEodEHKM0ANFvJT0F+6CvsYYwiYijmorJTXeEGs08ONdD/g/aoBXsPil2KyJ5BPo09EcFNKMfR6Kkv+SnorTNz0ImQn9dfJAC3zx3LQUQdRZFZluEvzsU9CUUd6v11rje+MVZZJkXV346qiz/7OOYZl5YdWYvSdvP2TqEgoBU8yEc1q9qzCLi3bFyTCIhzayAyYrh4JDvY/zJBoIWfccZqMUOD+QMKvxGMJPjg3WYOCay2ymtUhiL+v6PHZkRi+yCby2o9bcO1VG3w3BQdLabIydSud10g5XgI5+BNIzJEoqu8keabJQItX01TCZI4q9oI05RSD7Pu5M0KwZPxSu2wH1aBnAvp++85yTBSQarTFVRIAj4VZyfcCIGLIP30ttpq7bNDswb43EoCI62Aq8+dM9FS6KNctFBI/ICvyJTOYdu2e4J7xSPewRcCR42mnVikk2Wy6E1Z6Z5wjcIhMxim5tV5pkFzIk9rgQQIGAQ0jg84neY4otPpwJy5SOqtNKR1CTsg5M6yqz0pLD7WB/RgQIQ8BKtH+ZYqz0DGgLQwozdVOclP+wNeZd+AdWCGH2hKPsRASnOkXvD32S/7NqSV7a0S7IWch7Ttm3uUzIcU2otjiGh/mOWGUx9Q2UL+20Gy2z0rDe661HFa2XP2w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(3023799007)(56012099006)(10067099003)(11063799006)(261022075727099003)(261026121527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c2h2U0tLbXVqcWVmUVd5WUllcXA4cTJlUlJ3enVOVFhrT3Z4dmc5SWFBZXpZ?=
 =?utf-8?B?Z3c5bFhjMmQ2U296WTZuMGpVeThzcEJNdHd1bDNtbEliL21ObTAwY08rZnZO?=
 =?utf-8?B?bkNHemVtMFNsd0RtRCtyMXdRNWVRVGw3N1V6TnplcU5vQkF0ZlZnbWNvMjlo?=
 =?utf-8?B?MG4yaG92Qk9Xc3o1bWFNL2M2UUdnalIybUxZNFkveERwWEkxbTdrUkh6Sm9s?=
 =?utf-8?B?c3BLdHFhZGxRdXB6Sllzd2dNV2JmK0lrMFFCVDEyVFpSUHdtQ0k4bmp4SGcw?=
 =?utf-8?B?bjE4MkRiTVhWb3U0bVBSSWFNMzNibDF2WXJqQWllbCsydEppK3F6Z2YvbDRI?=
 =?utf-8?B?ekN5WEQ2bUJXU3l1ajk2U2IzSllLWkgvNU45ci9FeUlBREdNOTNwOXN4eFdG?=
 =?utf-8?B?TjA0aEk4RUgwOXJNdDhrT080Y3pKc2Z5YVJHMUQyZE1nSXV1N3JRUE9uL3pZ?=
 =?utf-8?B?QXk0TFZSMVd6NTVpellta3FadTFBeEUySnh3R0JFT1RaODNaaFhoVkJNNkQw?=
 =?utf-8?B?bmIvQXFRbkRHSmY2SWJzcERTRG50T05VamU5cGNXL2FRUm1XNGhQeHNGY2Rp?=
 =?utf-8?B?OE1jZStuUmpIY2hYdGdycDBZR3JTUkpsS1NNWmlGbEo3OVJqdzZ0K0RzWStG?=
 =?utf-8?B?b0xrSytucW1OQUNwTVh3akR4TVU3TWI5VFA1SCtpZWtXWEUvVzZWS3RoN25Q?=
 =?utf-8?B?Y3lDeHpDbUpLRVZDRmNJNmQ0Y0hBYmVsN3hSTUZqTytVVWIwcUl5cDdQNkNw?=
 =?utf-8?B?MWxMdFVqT2MvVk1NaDhWK1VTQkplT2Rza1Q1S1pReVAxNG5uRGVIQVNITHox?=
 =?utf-8?B?UnBYanV5TzFoSWJZeXozQVVvM3ZZbm1ieGduWXdDb1ZLNEZzQVBOSjNpWGov?=
 =?utf-8?B?Yll5emI1dmdBMkJ2WURXdWdBNGxQRXZ6NWdTaDU0eVA3T2twdHk5Nk9TZU1Q?=
 =?utf-8?B?cVA5ZUN4YlA2cUNtL0RuTzdYa2ZMQUF6ZzB5Tm9lWENETFBLTmxLbHhPV0cy?=
 =?utf-8?B?cEdRTFhaM1RFb3dqaGV3dERVUkxINEZFSExCYjAxOE5aSmU0dVRLWEdBUEZH?=
 =?utf-8?B?NkYxaStDTFRHUk1XbUt4U3hPVXpUVEprOCtuczVKSXRFTitqK2JIbnBFTElU?=
 =?utf-8?B?R2luZGpJcGloTnN3TlQ5cTlSUTNBMGQ2QUpLUGhINTNYc1RqQUJzNEFHWFQ5?=
 =?utf-8?B?SGt3WWx2a2lIVjhBNVovNzZma2YzdklKSFhRMy9VOVlvODR2OGw4NWwvcnJQ?=
 =?utf-8?B?eEQ3MndOQmhscG4rN0I3V3VuWlBTelU0bmRSYWo5Vk1WcFBCNC9zajFUMGYz?=
 =?utf-8?B?TWttTktyakR2ZFVLWWM0TDhiMzZ0dUIvWDI3OUl3aDZQam14MTN1TStUdHNH?=
 =?utf-8?B?NVBnK1BoRTBMdU5kZFpIeDlqZDQwaGRuK2ExUWtyaG9qZGFlYUpXVXorS0VW?=
 =?utf-8?B?ZW44M0JzQ3RodGUyK0c1UEw3ZmdtemlFa05EZjBEaVB0T3l4ZHlwSnVYUEFs?=
 =?utf-8?B?b0tpbjlnZE5EaXJGTnpuWWlQTkxyYUE3cTVua25RL3RiTkhFWlFHUU9iLzds?=
 =?utf-8?B?WHNNVnRCTkcvU3JMd0I0ZE13eTE0VXE2MUxzdjRldlJNYzRDSDc4MUt0ZWs0?=
 =?utf-8?B?Tzd1NVJhT3ZINnJZZlMyVDhiWklCZUowajArdE5OMENEQ3RLME15WDBkQjdi?=
 =?utf-8?B?SmtrZXdGaUxld0VCWnFDOGRscVB1S2hWVSt2MjFpN20xT2VWZkxrQllsYzZl?=
 =?utf-8?B?V0RXQTk2VnhOZnNmV3ZLYzRRTjVNSWxmU2d5NkV4Ti8xc3hTNmZ4bno4bklD?=
 =?utf-8?B?YS94ckZVanBZZlRieHhXL3h2d2NoVmxGK3hEdEdsdjUxc0FHYm9VYzJ2c0NJ?=
 =?utf-8?B?cjg2bmxNNTRUUmxnQXdkcEg3d1ZQNWpzMERIWUdWYkdxUXkvVVBZUTdBM0g1?=
 =?utf-8?B?V0VmbmFYTDYxU1g3ZElBcUNDd083Szd5NExsdU43b0lFcEhodEZoemFuTGc3?=
 =?utf-8?B?QTRueHkwMzVqcjhuMnU5YXJoTVBobWFMd1dLM01uVTJUWWRCMWVYNDF0TXFB?=
 =?utf-8?B?RDZrbHBiSmhwbi9uK2FLOHlBdTMvVW1hM1g5TERoZk1xSUZJMDZET00rTkZL?=
 =?utf-8?B?emxCb3Vhb2M0QlNqTHFkWEJCZ3pXSnJ4dUYxZG94WVh1RFM5OXl1TW9vbDBi?=
 =?utf-8?B?YzJ4TkJKQXVONFNjNXF2L0Q5MnlEVnRmaE9EQnFjdVB5MDFnTCtBTktrNWQw?=
 =?utf-8?B?TGR6dmF5d0FXL3UrM3N4R3VkN3VKUWNwQzBUK3FlOWNpaXZhQXRUVkl5emxa?=
 =?utf-8?B?UVhFMzJBQUVFVHlmS1YvQTFLQ0hrSkRqQThTdGpzUjZpYm8yaGJLZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e842174e-6eff-438b-6895-08df4f9c1528
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:13:10.0465
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ahVIAmfR3+G2OSlxJrJOv8cIIQNmu34OqE0SnogPK6Zsbl8pum9eW8zIwnhtz5zqTuPOKKds0/uZSfC4pSI20Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7242



On 27/11/2026 19:17, Fernando Fernandez Mancera wrote:
> Historically, the IPv4 protocol has been linked to the core INET
> subsystem. Because shared infrastructure like the TCP/UDP engine,
> routing or INET hashtables live inside net/ipv4/, it has been impossible
> to compile a kernel with only IPv6 support.
> 
> This patch introduces the CONFIG_IPV4 Kconfig symbol, which is set to
> 'def_bool y' for now. This does not allow to completely disable the
> IPv4 stack yet but it lays the necessary build-system work for that
> goal.
> 
> In addition, multiple subsystems Kconfig symbols across networking
> features like tunnels, drivers and filesystems have been adjusted to
> depend on IPv4. Keep on mind that follow-up work is required to convert
> the Kconfig symbol to bool and remove the dependency on IPv4 where it
> makes sense.
> 
> Acked-by: Chuck Lever <cel@kernel.org>
> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
> ---

[..]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/Kconfig b/drivers/net/ethernet/mellanox/mlx5/core/Kconfig
> index 925ee25d05b4..99d998aa7e9b 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/Kconfig
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/Kconfig
> @@ -12,6 +12,7 @@ config MLX5_CORE
>   	depends on PTP_1588_CLOCK_OPTIONAL
>   	depends on PCI_HYPERV_INTERFACE || !PCI_HYPERV_INTERFACE
>   	depends on HWMON || !HWMON
> +	depends on IPV4 || !INET

Is this one needed? I don't see what in MLX5_CORE itself uses IPv4.

MLX5_CORE without MLX5_CORE_EN builds today with INET=n, so with no
net/ipv4 at all. All the mlx5 users of IPv4-only code are under
MLX5_CORE_EN or under options that depend on it.

With this line an IPV4=n kernel loses mlx5_core, and with it mlx5_vdpa,
mlx5-vfio-pci, fwctl and mlx5_dpll, which do not use IPv4. It also
makes the MLX5_CORE_EN change below redundant, as MLX5_CORE_EN already
depends on INET && MLX5_CORE.

 >  config MLX5_CORE_EN
 > -	depends on NETDEVICES && ETHERNET && INET && PCI && MLX5_CORE
 > +	depends on NETDEVICES && ETHERNET && INET && PCI && MLX5_CORE && IPV4

This one is needed, and it is enough on its own.

Unless I am missing a user in the core, please drop the MLX5_CORE line
in the next version and keep only this one.

Thanks,
Tariq

