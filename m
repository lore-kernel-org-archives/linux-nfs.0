Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033757;
	b=GoCxP4Ae59GRDNenOc81jd2DxHMtwjWZwpHgMNqL+So3A0Y7OQeQDs1l6x5LkEOTDaVJ
	 uvhkDGTJH36kUH1mhm6eZ72fwG1tjPlfX2Zo3fmlo6gAon+R4OZxn13uCE3fNos66kH80
	 EDM61DbVDFHdq9AFVTid5Stl5+7kJ2w5EfSAEUyPjlJzM79lHSNbSeIvU05kZS2HmelHs
	 W+Y6fQnqlMgW3iYAIgdvtA2jgzsuZjVHH2/507gKdMsoprtVgMQ6lgqR/Zx4lNGBMCjIs
	 gEskfR5EzmuQAQauKYMlE3pzZCT5o1DaucjN4khzzyDdZd7Nje14uepvOVmN308YESg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033757;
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
	bh=Ui+UzsN1LzySP4ahGewzonkjHOKpZNQHqFtRTTPup08=;
	b=2VTuNgABe23VegMcOJo0DkJwA2bENJljQH2ATIpfpiGbGqVcRZANsqKL1FZ5vH+6S89o
	 UkS0zawjwgLGopFfaA4kPx4xxoFAXghxlmVFtNsro4VKLxEr4u2IYztdPhrJk31TJGHRZ
	 6ALf36Xa7lJNNCCJNVFWff4u920sAK5aACJphZOx4bAN1k32oAZtVI18mOOXh/wdJFYSq
	 nOL9NZprlqj4ORNZkTmYqAfH1VAxdVe9XUu9BobTMZ2VO2ZO2LcpP9Pa99O7I2X59r7If
	 aA8rtxzNlpE38m21ie0T8IBbe4KOIQHpOvkAe/6DnAha1hGu8kxRAukxRfzO7eLayBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y774AzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.10
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011010.outbound.protection.outlook.com [40.107.208.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE23606A32A;
	Mon, 30 Nov 2026 10:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE23606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y774AzqW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q01GUSctzbJ2s2MSm82gE7bgl6xRto7hRCluP81pDjugQ20ADZLmtT0yWxRq7EAZoNfp0duoTGGAhemvRrUWFZxztjcysni0woB8Lol+WQshytD9JTXXigcAqkAf/zNagWfTh1x0tQVSIOuuZXBA/Jt8kMj9yqNbhKi4VCGekT/FYlgegduAWWhO8rMZZw/Y2qQJNvGGdfXxHm4dIB/O5sChGTeHBl87wJS6rS+83dUappsObikCgFrW3ywmPJFiHnxNWaYgdtrKuE8NsqDFEtvwwdi+1ip7dzbZvaZ6ChQO9gr7AxpSgrp/IpO8Y4fPeufQU4B1HTo+KvN6vwKNWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ui+UzsN1LzySP4ahGewzonkjHOKpZNQHqFtRTTPup08=;
 b=EtF+zh/TrX61Fvt/3S+CwQwPOxkbJQqA42XA7ucNS49Qp/w9Zaar0XPfzVekiX570EIICrobSGTQo+1Vsa1XRmLw4e/daxdERv1a/rzCAjpeYoLBD8tHdQUckFbjaMxvrTslFP7qo1rP6VHSNNFS3hJxFJUE+NadPMPhkoUTU/keB7TDvQILAbau37M6w0FhH859ouiFx8xHtsM6lrfNLukpM17X/eHjZ4ct+TSAhvyWQNmW4hqk4ci0B5FWvT7jZjtusmY263j6zYSEdbCEnG4BdXgVnLNwLtP5IvPPvLU621h6Xl56S6pvQ2JhFjYgVUgI9kDKaEEWPyKISosEmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ui+UzsN1LzySP4ahGewzonkjHOKpZNQHqFtRTTPup08=;
 b=Y774AzqWvSS3NlgRWAHG9bniFa7Rf1Gh+37ZYQABJRPwZtn64AM9IhAYQC7pdA7zIDvK0vcI6pP4wStDT8w9H+xxRWdXbo0FL8BEYoXYxpf7eg2/ZWYTifo91eJBfd+86zIUkRvFRn1W7U70fP6yvLCFnrHX70Rr/k2gUBj5jJ0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8817.namprd12.prod.outlook.com (2603:10b6:806:347::8)
 by DS0PR12MB6582.namprd12.prod.outlook.com (2603:10b6:8:d2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:15:48 +0000
Received: from SN7PR12MB8817.namprd12.prod.outlook.com
 ([fe80::2315:726d:7ec3:416e]) by SN7PR12MB8817.namprd12.prod.outlook.com
 ([fe80::2315:726d:7ec3:416e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:15:47 +0000
Message-ID: <511e5b35-1f65-4276-a4ec-1c4944d58198@amd.com>
Date: Mon, 30 Nov 2026 10:15:26 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v4 01/16] ipv4: introduce CONFIG_IPV4 to decouple
 the IPv4 stack
To: Allison Henderson <achender@kernel.org>,
 Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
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
 Julian Anastasov <ja@ssi.bg>, Jamal Hadi Salim <jhs@mojatatu.com>,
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
 <61952c5b2bf3929ea7cca107de65a6fa48d7d14a.camel@kernel.org>
Content-Language: en-US
From: Andy Moreton <andy.moreton@amd.com>
In-Reply-To: <61952c5b2bf3929ea7cca107de65a6fa48d7d14a.camel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0534.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:2c5::19) To SN7PR12MB8817.namprd12.prod.outlook.com
 (2603:10b6:806:347::8)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8817:EE_|DS0PR12MB6582:EE_
X-MS-Office365-Filtering-Correlation-Id: 1011d260-3c80-43d6-a013-08df4ecae6f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|11063799006|4143699003|6133799003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|261009221227099003|22082099003|18002099003|3023799007|260925021911599003|260925021311599003|260925022911599003|56012099006|10067099003|261102124527099003|261102123227099003|261026140227099003|261102130727099003|261021123027099003|261021121427099003|261021135927099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	0hvg0qGvPlIenhE9+xB27fiwycbu/oXUcUItubSw3D0R26b2+wbHDIcA3QqHJyxOooFEYuU0Ui+VBPlsmut5PTffxHc00lnKXK/qQYJCJnqz+zByuB0fN43N1r1X2GFLshF8KhRJDOpb/KU7p5qlZWbL5Ynfor5Tp2nwfs+FtW/4eYr2bghj2L0ApBNpDgdPHgN1UIWPTyiQEKeSa/w6f5OaVWn5R4S0C16vLhY88JHHfk9S6/vX5dK5/Ik5wWOSMJbiQyE87MXb8UV54ZUArLJ6qrMDM58XnbiukSFcJGqGVexXTacyD43uHdPuJYuFzI4hLRrduS7wvCx1R9No/G/t6labzmQ9qQs17l1QK9bJvYiAxJ7Dz5kc8/H51ARiAkCRtDkvFn5bMR9epvwa2s4HHpC7bKeCYqfVF5Zn8ckXy/9XJIr8958fIPOFkNl62SD7BMFMV54qQszedt2rtHoI0dE1IAsbQvS1/nyeuM9kNr0vWMFlzih4ymStkd4TJM+eLZvL4wYj/v5vSSHGnEqEfaoS6ezjzGwxUub8EcVTBGGOYdiCxv+aMHONuHSkPZ+Dr3BxFGuW2a3r6EQwj6aShizX7TqQ0DIoXkBkgrzNInSc79SXY5M92Gd3pxG1cg9JdAGEaPmAXQoPT3DP3uNGa+h+tBY8SKXTVB63Qbw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8817.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(3023799007)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(10067099003)(261102124527099003)(261102123227099003)(261026140227099003)(261102130727099003)(261021123027099003)(261021121427099003)(261021135927099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VGhQSDVwLzZUUlRQMldFWTM0QzNLdGxyOENYTm9GWXRoM0F6d0w0QW53UGRF?=
 =?utf-8?B?WGJyWW16UzhSbWRMbWJjL1cyVDdjT1dEaXFFemFYNndicis5ZDZ4MmhLcUJC?=
 =?utf-8?B?Ujk5bG5Fcit5MWp6VzVZdXd0bEQ4cWhkSi93dnRuc25wL29NVjhLcHpsQmhL?=
 =?utf-8?B?ckhHOTNkbVQ0TW9oMklsU2g3ZjAwUStVN0F3d2taenRiMEFJZGZRNFZYalVS?=
 =?utf-8?B?WVIvZnhTNHNUQTVuT2pIK3V2NlpiTS9DWnpFdzVxZ0JnYURCYjJEODh1ZTZi?=
 =?utf-8?B?N2c0Yi8vdnk5ekRRYUVUcmQrelFhdDByd2NSVkNDczBoc2tycmlta2xQb3Bs?=
 =?utf-8?B?c3lYVXVnRzhyNnJ3YzZPYUZOVlZJOFFFNzJZWS9aMzYwODI1bkxuTWluUVVW?=
 =?utf-8?B?ZTlzL0ZJdWd4RElXV3VnMHRjZEV6clFzY0I4Wm1zbS9CMDVwUG9OUk1pSFJz?=
 =?utf-8?B?SWszci9mVFJDTWZjbU54ZlVPZ2RYYmJCNWM1Uk1qQVdlTGh6a3JXaXNGT3pp?=
 =?utf-8?B?VkVoUW1NNkpZeCtSaWlRSURwdXBIbDRObkZkdHkwb2t3cm9GaEYya3A0TWUz?=
 =?utf-8?B?RXFVZjlUdmhURzJ4emc5TW96YTJNTmpXcCsxaC8yb0t4S3NwOW5zQ1E5ekhR?=
 =?utf-8?B?YVVkckRBTWFkQnQ5UVNGSjF5a0lnU1JOdDlaR3JVRU1TRWVUb2EyUHVlR3pT?=
 =?utf-8?B?SGRlNGtncDkrd0VYMlhJWWR6MndCWlB1djNJcGpCSFNOYlFXbm4zSSt1dXRK?=
 =?utf-8?B?emV1VnIrdDJid3VjbFlraE1lc0kwdjMxallMaG14SXRuZTh3UlhFMk9Zb3Q3?=
 =?utf-8?B?VVBEdXhVSFlxODR1SHN5NEo5TFowdnZZZmFwbG9mVzh4SU1YdmxJbWtsaHp1?=
 =?utf-8?B?TW9jWGRSWkpqbXc5bHpXbXg3d0VmdHFNT1IwMFo4L2c2N3VINCt5b1pzV3dC?=
 =?utf-8?B?WDBPb3NsTlVtdG5DMzZsYnF3dENJMEkvaWxpVWNDZFpaMW1NY2RsVEoyM1Er?=
 =?utf-8?B?MDhHL2RaN0E0U3BWQnBBQ2pyeFgwcmh2NjlQQmxQQjJ5N1RiWkF0WitoUmhJ?=
 =?utf-8?B?TnRvcklOME4vNjlZVlVxc3BLaU9tWkZaMGF1b3d5a2VNTmtpNHVJT1NFS1lX?=
 =?utf-8?B?ZFJMVjNWaUc3aU9wdVZKR1Z5RXJRaUlKRmlYTUliVjR2OGxoTHpjZHlacGdh?=
 =?utf-8?B?eFlFWjhma0JpZGFYVjUwcXVBR0MzY05IalpRVURZRlRJZ2g3OENEQ3Z1RW9K?=
 =?utf-8?B?am5zZXBLYmliVmUvVk8vcUEwQ09Sai9WSkNXNXhKbDl5STh0N0NSYW5CdThB?=
 =?utf-8?B?dnk3SE0ydnAwbjY2Q0wrcWVxSW9QKzlKM28zOUk0MksrQ2l2ZDdWY1hXakZC?=
 =?utf-8?B?RGV0VVR0ZEI3TEthNGpjMmF4VG44SHFCQUtlNTMxaDhxa2xXVFB0RTBiVWVW?=
 =?utf-8?B?eGhoemdQT0ZEZTFaV1AvZDh2eTdmRkFlejN2aEVCUVpJYzlqNjVkYTNPTDkv?=
 =?utf-8?B?V2M1ZUllb0h0ZVpsb0p2SWpXVHpXMHZleEcyaVZ1U0pNZjl1ZGg5U0xEZWY4?=
 =?utf-8?B?STdJQjNqTE1ZWEEzeXg2bUtDTm9XR3orR1BjWFpMQ1FBbEhKNGhSekM1SE81?=
 =?utf-8?B?UUV3azhtY3dPM0x4SWtmRGhidEVoMEM0aXkyOWI2blpBSDhwQ2VjNk5KLytY?=
 =?utf-8?B?NFArZXY4eHRyUWMxN1BpcDhudU9iYlR1dkJxTUNFNnczVDdqOFpuR2doNnRn?=
 =?utf-8?B?WVpKSitLRUs5eGJFU05Tc1MwSjRVTW9TWWxLWkhxcEhPT085SzJzUkY1T0pY?=
 =?utf-8?B?NFB6eTJiRXFwc2g0dEZSYklkaVVUQjFmUm1BUzExYTdaMWxUUGswTVZXZDFr?=
 =?utf-8?B?R0daZW5yb3dYYjVPRkFZZHlYc2g3cXErNytrL2lOdGdJQlRBcEd0eUlORmZ5?=
 =?utf-8?B?LzMyaStnM2lZd1hsS1dJUnQwdGs1LzQvMWtLRUVWUzZ6TFNuc2tIOHZpeW45?=
 =?utf-8?B?UVI4bUdzSk05Wk91aU0rNmFWdExVc3U2RVRKdk84cUkwZStVeVgzdDVmMTNF?=
 =?utf-8?B?b2VCUmx5L1MwWVVLR0dVc0plbHlzaWZOV1YzS1VkN0E4QVBHd1hIOWFsVUhM?=
 =?utf-8?B?MHQyMFYyRS81b2JDYkppQUNmOFNxaytvZGV5WVh5RjRSRUpVN0M0M1R1WjVo?=
 =?utf-8?B?SUNRSnBlRTNQRXJKNU5ScTh3TlpqWUFWUW5VNjI0cFVkYzJYVUoreFZISC9Z?=
 =?utf-8?B?Vlk1TXhNTEUxLythMkpTZ2xSL3BrQUlsejE0Rm42bkpubTE1VVhPWEk4LzJK?=
 =?utf-8?B?ajFiaSt3OXZONXRrRC9zZzRBbDRONk0yU05acWJCd05ibWk0WVBTUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1011d260-3c80-43d6-a013-08df4ecae6f6
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8817.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:15:47.7489
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RaO4128aK5tKvcitA6HgOAWEro7gLgBxYG0zsUllnEzjOI8VLPJg7WSS6Lq7lRpSFA/h2+/GkQZUhNRZM/VxdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6582

On 11/30/26 05:01, Allison Henderson wrote:
> On Fri, 2026-11-27 at 18:17 +0100, Fernando Fernandez Mancera wrote:
>> Historically, the IPv4 protocol has been linked to the core INET
>> subsystem. Because shared infrastructure like the TCP/UDP engine,
>> routing or INET hashtables live inside net/ipv4/, it has been impossible
>> to compile a kernel with only IPv6 support.
>>
>> This patch introduces the CONFIG_IPV4 Kconfig symbol, which is set to
>> 'def_bool y' for now. This does not allow to completely disable the
>> IPv4 stack yet but it lays the necessary build-system work for that
>> goal.
>>
>> In addition, multiple subsystems Kconfig symbols across networking
>> features like tunnels, drivers and filesystems have been adjusted to
>> depend on IPv4. Keep on mind that follow-up work is required to convert
>> the Kconfig symbol to bool and remove the dependency on IPv4 where it
>> makes sense.
>>
>> Acked-by: Chuck Lever <cel@kernel.org>
>> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
>> ---
>>  drivers/infiniband/Kconfig                    |  2 +-
>>  drivers/infiniband/sw/rxe/Kconfig             |  2 +-
>>  drivers/net/Kconfig                           | 23 ++++++++++---------
>>  drivers/net/ethernet/chelsio/Kconfig          |  2 +-
>>  drivers/net/ethernet/intel/Kconfig            |  2 ++
>>  drivers/net/ethernet/marvell/prestera/Kconfig |  1 +
>>  .../net/ethernet/mellanox/mlx5/core/Kconfig   |  3 ++-
>>  drivers/net/ethernet/mellanox/mlxsw/Kconfig   |  1 +
>>  drivers/net/ethernet/qlogic/Kconfig           |  2 ++
>>  drivers/net/ethernet/rocker/Kconfig           |  1 +
>>  drivers/net/ethernet/sfc/Kconfig              |  1 +
>>  drivers/net/ethernet/stmicro/stmmac/Kconfig   |  1 +
>>  drivers/net/ethernet/sun/Kconfig              |  2 +-
>>  drivers/net/ethernet/via/Kconfig              |  1 +
>>  drivers/net/ppp/Kconfig                       |  1 +
>>  .../broadcom/brcm80211/brcmfmac/Kconfig       |  1 +
>>  drivers/net/wireless/intel/iwlwifi/Kconfig    |  1 +
>>  drivers/nvme/host/Kconfig                     |  2 +-
>>  drivers/nvme/target/Kconfig                   |  2 +-
>>  drivers/s390/net/Kconfig                      |  1 +
>>  drivers/scsi/cxgbi/cxgb3i/Kconfig             |  2 +-
>>  drivers/scsi/cxgbi/cxgb4i/Kconfig             |  2 +-
>>  drivers/target/iscsi/Kconfig                  |  2 +-
>>  drivers/target/iscsi/cxgbit/Kconfig           |  2 +-
>>  fs/Kconfig                                    |  1 +
>>  fs/afs/Kconfig                                |  2 +-
>>  fs/nfs/Kconfig                                |  2 +-
>>  fs/nfsd/Kconfig                               |  2 +-
>>  net/Kconfig                                   | 12 ++++++----
>>  net/batman-adv/Kconfig                        |  6 ++---
>>  net/bridge/Kconfig                            |  2 +-
>>  net/bridge/netfilter/Kconfig                  |  3 ++-
>>  net/ipv4/Kconfig                              | 21 ++++++++++++++---
>>  net/ipv4/Makefile                             | 21 ++++++++---------
>>  net/ipv4/netfilter/Kconfig                    |  2 +-
>>  net/ipv6/Kconfig                              | 17 ++++++++++----
>>  net/ipv6/netfilter/Kconfig                    |  2 +-
>>  net/l2tp/Kconfig                              |  2 +-
>>  net/mptcp/Kconfig                             |  2 +-
>>  net/netfilter/Kconfig                         |  2 +-
>>  net/netfilter/ipset/Kconfig                   |  2 +-
>>  net/netfilter/ipvs/Kconfig                    |  2 +-
>>  net/rds/Kconfig                               |  1 +
>>  net/rxrpc/Kconfig                             |  2 +-
>>  net/sched/Kconfig                             |  2 +-
>>  net/sctp/Kconfig                              |  2 +-
>>  net/smc/Kconfig                               |  2 +-
>>  net/sunrpc/Kconfig                            |  2 +-
>>  net/tipc/Kconfig                              |  1 +
>>  net/xfrm/Kconfig                              | 10 ++++++--
>>  security/smack/Kconfig                        |  1 +
>>  51 files changed, 120 insertions(+), 66 deletions(-)
>>
>> diff --git a/drivers/infiniband/Kconfig b/drivers/infiniband/Kconfig
>> index 086195758a8a..e9302002b6ea 100644
>> --- a/drivers/infiniband/Kconfig
>> +++ b/drivers/infiniband/Kconfig
>> @@ -3,7 +3,7 @@ menuconfig INFINIBAND
>>  	tristate "InfiniBand support"
>>  	depends on HAS_IOMEM && HAS_DMA
>>  	depends on NET
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	depends on !ALPHA
>>  	select DMA_SHARED_BUFFER
>>  	select IRQ_POLL
>> diff --git a/drivers/infiniband/sw/rxe/Kconfig b/drivers/infiniband/sw/rxe/Kconfig
>> index 1ed5b63f8afc..e4272f863944 100644
>> --- a/drivers/infiniband/sw/rxe/Kconfig
>> +++ b/drivers/infiniband/sw/rxe/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config RDMA_RXE
>>  	tristate "Software RDMA over Ethernet (RoCE) driver"
>> -	depends on INET && PCI && INFINIBAND && 64BIT
>> +	depends on INET && IPV4 && PCI && INFINIBAND && 64BIT
>>  	depends on INFINIBAND_VIRT_DMA
>>  	select NET_UDP_TUNNEL
>>  	select CRC32
>> diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
>> index cb4d4bb87afc..cfee984cbc64 100644
>> --- a/drivers/net/Kconfig
>> +++ b/drivers/net/Kconfig
>> @@ -40,7 +40,7 @@ if NET_CORE
>>  
>>  config BONDING
>>  	tristate "Bonding driver support"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	depends on TLS || TLS_DEVICE=n
>>  	help
>>  	  Say 'Y' or 'M' if you wish to be able to 'bond' multiple Ethernet
>> @@ -73,7 +73,7 @@ config DUMMY
>>  
>>  config WIREGUARD
>>  	tristate "WireGuard secure network tunnel"
>> -	depends on NET && INET
>> +	depends on NET && INET && IPV4
>>  	select NET_UDP_TUNNEL
>>  	select DST_CACHE
>>  	select CRYPTO_LIB_CURVE25519
>> @@ -102,7 +102,7 @@ config WIREGUARD_DEBUG
>>  
>>  config OVPN
>>  	tristate "OpenVPN data channel offload"
>> -	depends on NET && INET
>> +	depends on NET && INET && IPV4
>>  	select DST_CACHE
>>  	select NET_UDP_TUNNEL
>>  	select CRYPTO
>> @@ -198,7 +198,7 @@ config IPVLAN_L3S
>>  
>>  config IPVLAN
>>  	tristate "IP-VLAN support"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	help
>>  	  This allows one to create virtual devices off of a main interface
>>  	  and packets will be delivered based on the dest L3 (IPv6/IPv4 addr)
>> @@ -229,7 +229,7 @@ config IPVTAP
>>  
>>  config VXLAN
>>  	tristate "Virtual eXtensible Local Area Network (VXLAN)"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select NET_UDP_TUNNEL
>>  	select GRO_CELLS
>>  	help
>> @@ -244,7 +244,7 @@ config VXLAN
>>  
>>  config GENEVE
>>  	tristate "Generic Network Virtualization Encapsulation"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select NET_UDP_TUNNEL
>>  	select GRO_CELLS
>>  	help
>> @@ -259,7 +259,7 @@ config GENEVE
>>  
>>  config BAREUDP
>>  	tristate "Bare UDP Encapsulation"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select NET_UDP_TUNNEL
>>  	select GRO_CELLS
>>  	help
>> @@ -271,7 +271,7 @@ config BAREUDP
>>  
>>  config GTP
>>  	tristate "GPRS Tunneling Protocol datapath (GTP-U)"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select NET_UDP_TUNNEL
>>  	help
>>  	  This allows one to create gtp virtual interfaces that provide
>> @@ -288,7 +288,7 @@ config GTP
>>  
>>  config PFCP
>>  	tristate "Packet Forwarding Control Protocol (PFCP)"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select NET_UDP_TUNNEL
>>  	help
>>  	  This allows one to create PFCP virtual interfaces that allows to
>> @@ -301,7 +301,7 @@ config PFCP
>>  
>>  config AMT
>>  	tristate "Automatic Multicast Tunneling (AMT)"
>> -	depends on INET && IP_MULTICAST
>> +	depends on INET && IP_MULTICAST && IPV4
>>  	select NET_UDP_TUNNEL
>>  	help
>>  	  This allows one to create AMT(Automatic Multicast Tunneling)
>> @@ -471,6 +471,7 @@ config NETKIT
>>  
>>  config NET_VRF
>>  	tristate "Virtual Routing and Forwarding (Lite)"
>> +	depends on IPV4
>>  	depends on IP_MULTIPLE_TABLES
>>  	depends on NET_L3_MASTER_DEV
>>  	depends on IPV6_MULTIPLE_TABLES || IPV6=n
>> @@ -604,7 +605,7 @@ source "drivers/net/hyperv/Kconfig"
>>  config NETDEVSIM
>>  	tristate "Simulated networking device"
>>  	depends on DEBUG_FS
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	depends on PSAMPLE || PSAMPLE=n
>>  	depends on PTP_1588_CLOCK_MOCK || PTP_1588_CLOCK_MOCK=n
>>  	depends on TLS || TLS=n
>> diff --git a/drivers/net/ethernet/chelsio/Kconfig b/drivers/net/ethernet/chelsio/Kconfig
>> index 96d7779cd2f0..c738820688e0 100644
>> --- a/drivers/net/ethernet/chelsio/Kconfig
>> +++ b/drivers/net/ethernet/chelsio/Kconfig
>> @@ -48,7 +48,7 @@ config CHELSIO_T1_1G
>>  
>>  config CHELSIO_T3
>>  	tristate "Chelsio Communications T3 10Gb Ethernet support"
>> -	depends on PCI && INET
>> +	depends on PCI && INET && IPV4
>>  	select FW_LOADER
>>  	select MDIO
>>  	help
>> diff --git a/drivers/net/ethernet/intel/Kconfig b/drivers/net/ethernet/intel/Kconfig
>> index 780f113986ea..ce1c68e9cdf6 100644
>> --- a/drivers/net/ethernet/intel/Kconfig
>> +++ b/drivers/net/ethernet/intel/Kconfig
>> @@ -195,6 +195,7 @@ config IXGBE_IPSEC
>>  	bool "IPSec XFRM cryptography-offload acceleration"
>>  	depends on IXGBE
>>  	depends on XFRM_OFFLOAD
>> +	depends on IPV4 || !INET
>>  	default y
>>  	select XFRM_ALGO
>>  	help
>> @@ -221,6 +222,7 @@ config IXGBEVF_IPSEC
>>  	bool "IPSec XFRM cryptography-offload acceleration"
>>  	depends on IXGBEVF
>>  	depends on XFRM_OFFLOAD
>> +	depends on IPV4 || !INET
>>  	default y
>>  	select XFRM_ALGO
>>  	help
>> diff --git a/drivers/net/ethernet/marvell/prestera/Kconfig b/drivers/net/ethernet/marvell/prestera/Kconfig
>> index f2f7663c3d10..257afbb3c434 100644
>> --- a/drivers/net/ethernet/marvell/prestera/Kconfig
>> +++ b/drivers/net/ethernet/marvell/prestera/Kconfig
>> @@ -7,6 +7,7 @@ config PRESTERA
>>  	tristate "Marvell Prestera Switch ASICs support"
>>  	depends on NET_SWITCHDEV && VLAN_8021Q
>>  	depends on BRIDGE || BRIDGE=n
>> +	depends on IPV4 || !INET
>>  	select NET_DEVLINK
>>  	select PHYLINK
>>  	help
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/Kconfig b/drivers/net/ethernet/mellanox/mlx5/core/Kconfig
>> index 925ee25d05b4..99d998aa7e9b 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/Kconfig
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/Kconfig
>> @@ -12,6 +12,7 @@ config MLX5_CORE
>>  	depends on PTP_1588_CLOCK_OPTIONAL
>>  	depends on PCI_HYPERV_INTERFACE || !PCI_HYPERV_INTERFACE
>>  	depends on HWMON || !HWMON
>> +	depends on IPV4 || !INET
>>  	help
>>  	  Core driver for low level functionality of the ConnectX-4 and
>>  	  Connect-IB cards by Mellanox Technologies.
>> @@ -28,7 +29,7 @@ config MLX5_FPGA
>>  
>>  config MLX5_CORE_EN
>>  	bool "Mellanox 5th generation network adapters (ConnectX series) Ethernet support"
>> -	depends on NETDEVICES && ETHERNET && INET && PCI && MLX5_CORE
>> +	depends on NETDEVICES && ETHERNET && INET && PCI && MLX5_CORE && IPV4
>>  	select PAGE_POOL
>>  	select PAGE_POOL_STATS
>>  	select DIMLIB
>> diff --git a/drivers/net/ethernet/mellanox/mlxsw/Kconfig b/drivers/net/ethernet/mellanox/mlxsw/Kconfig
>> index 2229a2694aa5..fb3028600724 100644
>> --- a/drivers/net/ethernet/mellanox/mlxsw/Kconfig
>> +++ b/drivers/net/ethernet/mellanox/mlxsw/Kconfig
>> @@ -53,6 +53,7 @@ config MLXSW_I2C
>>  
>>  config MLXSW_SPECTRUM
>>  	tristate "Mellanox Technologies Spectrum family support"
>> +	depends on IPV4 || !INET
>>  	depends on MLXSW_CORE && MLXSW_PCI && NET_SWITCHDEV && VLAN_8021Q
>>  	depends on PSAMPLE || PSAMPLE=n
>>  	depends on BRIDGE || BRIDGE=n
>> diff --git a/drivers/net/ethernet/qlogic/Kconfig b/drivers/net/ethernet/qlogic/Kconfig
>> index 1203353238e5..aed78311ecaf 100644
>> --- a/drivers/net/ethernet/qlogic/Kconfig
>> +++ b/drivers/net/ethernet/qlogic/Kconfig
>> @@ -29,6 +29,7 @@ config QLA3XXX
>>  config QLCNIC
>>  	tristate "QLOGIC QLCNIC 1/10Gb Converged Ethernet NIC Support"
>>  	depends on PCI
>> +	depends on IPV4 || !INET
>>  	select FW_LOADER
>>  	help
>>  	  This driver supports QLogic QLE8240 and QLE8242 Converged Ethernet
>> @@ -68,6 +69,7 @@ config QLCNIC_HWMON
>>  
>>  config NETXEN_NIC
>>  	tristate "NetXen Multi port (1/10) Gigabit Ethernet NIC"
>> +	depends on IPV4 || !INET
>>  	depends on PCI
>>  	select FW_LOADER
>>  	help
>> diff --git a/drivers/net/ethernet/rocker/Kconfig b/drivers/net/ethernet/rocker/Kconfig
>> index 2318811ff75a..2f994bd6f9bd 100644
>> --- a/drivers/net/ethernet/rocker/Kconfig
>> +++ b/drivers/net/ethernet/rocker/Kconfig
>> @@ -19,6 +19,7 @@ if NET_VENDOR_ROCKER
>>  config ROCKER
>>  	tristate "Rocker switch driver (EXPERIMENTAL)"
>>  	depends on PCI && NET_SWITCHDEV && BRIDGE
>> +	depends on IPV4 || !INET
>>  	select CRC32
>>  	help
>>  	  This driver supports Rocker switch device.
>> diff --git a/drivers/net/ethernet/sfc/Kconfig b/drivers/net/ethernet/sfc/Kconfig
>> index e2898ec2e6e9..2bf5c2a185d2 100644
>> --- a/drivers/net/ethernet/sfc/Kconfig
>> +++ b/drivers/net/ethernet/sfc/Kconfig
>> @@ -18,6 +18,7 @@ if NET_VENDOR_SOLARFLARE
>>  
>>  config SFC
>>  	tristate "Solarflare SFC9100/EF100-family support"
>> +	depends on IPV4 || !INET
>>  	depends on PCI
>>  	depends on PTP_1588_CLOCK_OPTIONAL
>>  	select MDIO

Acked-by: Andy Moreton <andy.moreton@amd.com> # for sfc

>> diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
>> index c6559e749c0c..3facf3e02898 100644
>> --- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
>> +++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
>> @@ -1,6 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config STMMAC_ETH
>>  	tristate "STMicroelectronics Multi-Gigabit Ethernet driver"
>> +	depends on IPV4 || !INET
>>  	depends on HAS_IOMEM && HAS_DMA
>>  	depends on PTP_1588_CLOCK_OPTIONAL
>>  	depends on ETHTOOL_NETLINK
>> diff --git a/drivers/net/ethernet/sun/Kconfig b/drivers/net/ethernet/sun/Kconfig
>> index b0d3f9a2950c..75cde07dedd5 100644
>> --- a/drivers/net/ethernet/sun/Kconfig
>> +++ b/drivers/net/ethernet/sun/Kconfig
>> @@ -73,7 +73,7 @@ config CASSINI
>>  config SUNVNET_COMMON
>>  	tristate "Common routines to support Sun Virtual Networking"
>>  	depends on SUN_LDOMS
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	default m
>>  
>>  config SUNVNET
>> diff --git a/drivers/net/ethernet/via/Kconfig b/drivers/net/ethernet/via/Kconfig
>> index 00773f5e4d7e..dbb24d35dfbd 100644
>> --- a/drivers/net/ethernet/via/Kconfig
>> +++ b/drivers/net/ethernet/via/Kconfig
>> @@ -45,6 +45,7 @@ config VIA_RHINE_MMIO
>>  
>>  config VIA_VELOCITY
>>  	tristate "VIA Velocity support"
>> +	depends on IPV4 || !INET
>>  	depends on (PCI || (OF_ADDRESS && OF_IRQ))
>>  	depends on HAS_DMA
>>  	select CRC32
>> diff --git a/drivers/net/ppp/Kconfig b/drivers/net/ppp/Kconfig
>> index 4047f13b83dc..c5200fae5e4a 100644
>> --- a/drivers/net/ppp/Kconfig
>> +++ b/drivers/net/ppp/Kconfig
>> @@ -160,6 +160,7 @@ config PPPOE_HASH_BITS
>>  
>>  config PPTP
>>  	tristate "PPP over IPv4 (PPTP)"
>> +	depends on IPV4 || !INET
>>  	depends on NET_IPGRE_DEMUX
>>  	select PPPOX
>>  	help
>> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig
>> index 32794c1eca23..01a5b3310e1e 100644
>> --- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig
>> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig
>> @@ -1,6 +1,7 @@
>>  config BRCMFMAC
>>  	tristate "Broadcom FullMAC WLAN driver"
>>  	depends on CFG80211
>> +	depends on IPV4 || !INET
>>  	select BRCMUTIL
>>  	help
>>  	  This module adds support for wireless adapters based on Broadcom
>> diff --git a/drivers/net/wireless/intel/iwlwifi/Kconfig b/drivers/net/wireless/intel/iwlwifi/Kconfig
>> index 153a8368b412..3719fa0727c2 100644
>> --- a/drivers/net/wireless/intel/iwlwifi/Kconfig
>> +++ b/drivers/net/wireless/intel/iwlwifi/Kconfig
>> @@ -2,6 +2,7 @@
>>  config IWLWIFI
>>  	tristate "Intel Wireless WiFi Next Gen AGN - Wireless-N/Advanced-N/Ultimate-N (iwlwifi) "
>>  	depends on PCI && HAS_IOMEM && CFG80211
>> +	depends on IPV4 || !INET
>>  	depends on IWLMEI || !IWLMEI
>>  	select FW_LOADER
>>  	help
>> diff --git a/drivers/nvme/host/Kconfig b/drivers/nvme/host/Kconfig
>> index 31974c7dd20c..6e119cf475de 100644
>> --- a/drivers/nvme/host/Kconfig
>> +++ b/drivers/nvme/host/Kconfig
>> @@ -82,7 +82,7 @@ config NVME_FC
>>  
>>  config NVME_TCP
>>  	tristate "NVM Express over Fabrics TCP host driver"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	depends on BLOCK
>>  	select CRC32
>>  	select NET_CRC32C
>> diff --git a/drivers/nvme/target/Kconfig b/drivers/nvme/target/Kconfig
>> index 69bde270115e..f731a043f6a9 100644
>> --- a/drivers/nvme/target/Kconfig
>> +++ b/drivers/nvme/target/Kconfig
>> @@ -86,7 +86,7 @@ config NVME_TARGET_FCLOOP
>>  
>>  config NVME_TARGET_TCP
>>  	tristate "NVMe over Fabrics TCP target support"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	depends on NVME_TARGET
>>  	help
>>  	  This enables the NVMe TCP target support, which allows exporting NVMe
>> diff --git a/drivers/s390/net/Kconfig b/drivers/s390/net/Kconfig
>> index 0fd700c5745a..bfaedd228425 100644
>> --- a/drivers/s390/net/Kconfig
>> +++ b/drivers/s390/net/Kconfig
>> @@ -62,6 +62,7 @@ config QETH_L3
>>  	def_tristate y
>>  	prompt "qeth layer 3 device support"
>>  	depends on QETH
>> +	depends on IPV4 || !INET
>>  	help
>>  	  Select this option to be able to run qeth devices in layer 3 mode.
>>  	  To compile as a module choose M. The module name is qeth_l3.
>> diff --git a/drivers/scsi/cxgbi/cxgb3i/Kconfig b/drivers/scsi/cxgbi/cxgb3i/Kconfig
>> index 143e881ec77e..abb4a462cb37 100644
>> --- a/drivers/scsi/cxgbi/cxgb3i/Kconfig
>> +++ b/drivers/scsi/cxgbi/cxgb3i/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config SCSI_CXGB3_ISCSI
>>  	tristate "Chelsio T3 iSCSI support"
>> -	depends on PCI && INET
>> +	depends on PCI && INET && IPV4
>>  	select NETDEVICES
>>  	select ETHERNET
>>  	select NET_VENDOR_CHELSIO
>> diff --git a/drivers/scsi/cxgbi/cxgb4i/Kconfig b/drivers/scsi/cxgbi/cxgb4i/Kconfig
>> index dd1c8ff36b00..04b3e7b053dc 100644
>> --- a/drivers/scsi/cxgbi/cxgb4i/Kconfig
>> +++ b/drivers/scsi/cxgbi/cxgb4i/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config SCSI_CXGB4_ISCSI
>>  	tristate "Chelsio T4 iSCSI support"
>> -	depends on PCI && INET
>> +	depends on PCI && INET && IPV4
>>  	depends on PTP_1588_CLOCK_OPTIONAL
>>  	depends on THERMAL || !THERMAL
>>  	depends on ETHERNET
>> diff --git a/drivers/target/iscsi/Kconfig b/drivers/target/iscsi/Kconfig
>> index 44bbf1f32859..9488050028d1 100644
>> --- a/drivers/target/iscsi/Kconfig
>> +++ b/drivers/target/iscsi/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config ISCSI_TARGET
>>  	tristate "SCSI Target Mode Stack"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select CRC32
>>  	select CRYPTO_LIB_MD5
>>  	select CRYPTO_LIB_SHA1
>> diff --git a/drivers/target/iscsi/cxgbit/Kconfig b/drivers/target/iscsi/cxgbit/Kconfig
>> index bdeefa75f29e..7a2e585d76d7 100644
>> --- a/drivers/target/iscsi/cxgbit/Kconfig
>> +++ b/drivers/target/iscsi/cxgbit/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config ISCSI_TARGET_CXGB4
>>  	tristate "Chelsio iSCSI target offload driver"
>> -	depends on ISCSI_TARGET && CHELSIO_T4 && INET
>> +	depends on ISCSI_TARGET && CHELSIO_T4 && INET && IPV4
>>  	select CHELSIO_LIB
>>  	help
>>  	To compile this driver as module, choose M here: the module
>> diff --git a/fs/Kconfig b/fs/Kconfig
>> index 70a1d0760d28..c2847bcb5e8b 100644
>> --- a/fs/Kconfig
>> +++ b/fs/Kconfig
>> @@ -357,6 +357,7 @@ config GRACE_PERIOD
>>  
>>  config LOCKD
>>  	tristate
>> +	depends on IPV4 || !INET
>>  	depends on FILE_LOCKING
>>  	select CRC32
>>  	select GRACE_PERIOD
>> diff --git a/fs/afs/Kconfig b/fs/afs/Kconfig
>> index 682bd8ec2c10..e7ed46426f81 100644
>> --- a/fs/afs/Kconfig
>> +++ b/fs/afs/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config AFS_FS
>>  	tristate "Andrew File System support (AFS)"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select AF_RXRPC
>>  	select DNS_RESOLVER
>>  	select NETFS_SUPPORT
>> diff --git a/fs/nfs/Kconfig b/fs/nfs/Kconfig
>> index fd430718d02b..5d7c431082e1 100644
>> --- a/fs/nfs/Kconfig
>> +++ b/fs/nfs/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config NFS_FS
>>  	tristate "NFS client support"
>> -	depends on INET && FILE_LOCKING && MULTIUSER
>> +	depends on INET && FILE_LOCKING && MULTIUSER && IPV4
>>  	select CRC32
>>  	select LOCKD
>>  	select SUNRPC
>> diff --git a/fs/nfsd/Kconfig b/fs/nfsd/Kconfig
>> index ffb76761d6a8..153a9918214d 100644
>> --- a/fs/nfsd/Kconfig
>> +++ b/fs/nfsd/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config NFSD
>>  	tristate "NFS server support"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	depends on FILE_LOCKING
>>  	depends on FSNOTIFY
>>  	select CRC32
>> diff --git a/net/Kconfig b/net/Kconfig
>> index 76ab44aa439a..ca86f20540dd 100644
>> --- a/net/Kconfig
>> +++ b/net/Kconfig
>> @@ -135,9 +135,12 @@ config INET
>>  if INET
>>  source "net/ipv4/Kconfig"
>>  source "net/ipv6/Kconfig"
>> -source "net/netlabel/Kconfig"
>>  source "net/mptcp/Kconfig"
>>  
>> +if IPV4
>> +source "net/netlabel/Kconfig"
>> +endif # if IPV4
>> +
>>  endif # if INET
>>  
>>  config NETWORK_SECMARK
>> @@ -232,6 +235,7 @@ config BRIDGE_NETFILTER
>>  	depends on BRIDGE
>>  	depends on NETFILTER && INET
>>  	depends on NETFILTER_ADVANCED
>> +	depends on IPV4
>>  	select NETFILTER_FAMILY_BRIDGE
>>  	select SKB_EXTENSIONS
>>  	help
>> @@ -384,7 +388,7 @@ menu "Network testing"
>>  
>>  config NET_PKTGEN
>>  	tristate "Packet Generator (USE WITH CAUTION)"
>> -	depends on INET && PROC_FS
>> +	depends on INET && IPV4 && PROC_FS
>>  	help
>>  	  This module will inject preconfigured packets, at a configurable
>>  	  rate, out of a given interface.  It is used for network interface
>> @@ -451,7 +455,7 @@ config LWTUNNEL
>>  
>>  config LWTUNNEL_BPF
>>  	bool "Execute BPF program as route nexthop action"
>> -	depends on LWTUNNEL && INET
>> +	depends on LWTUNNEL && INET && IPV4
>>  	default y if LWTUNNEL=y
>>  	help
>>  	  Allows to run BPF programs as a nexthop action following a route
>> @@ -473,7 +477,7 @@ config NET_IEEE8021Q_HELPERS
>>  
>>  config NET_SELFTESTS
>>  	def_tristate PHYLIB
>> -	depends on PHYLIB && INET
>> +	depends on PHYLIB && INET && IPV4
>>  
>>  config NET_SOCK_MSG
>>  	bool
>> diff --git a/net/batman-adv/Kconfig b/net/batman-adv/Kconfig
>> index 58c408b7a7d9..5c66122c137c 100644
>> --- a/net/batman-adv/Kconfig
>> +++ b/net/batman-adv/Kconfig
>> @@ -33,7 +33,7 @@ config BATMAN_ADV_BATMAN_V
>>  
>>  config BATMAN_ADV_BLA
>>  	bool "Bridge Loop Avoidance"
>> -	depends on BATMAN_ADV && INET
>> +	depends on BATMAN_ADV && INET && IPV4
>>  	select CRC16
>>  	select NET_CRC32C
>>  	default y
>> @@ -46,7 +46,7 @@ config BATMAN_ADV_BLA
>>  
>>  config BATMAN_ADV_DAT
>>  	bool "Distributed ARP Table"
>> -	depends on BATMAN_ADV && INET
>> +	depends on BATMAN_ADV && INET && IPV4
>>  	default y
>>  	help
>>  	  This option enables DAT (Distributed ARP Table), a DHT based
>> @@ -56,7 +56,7 @@ config BATMAN_ADV_DAT
>>  
>>  config BATMAN_ADV_MCAST
>>  	bool "Multicast optimisation"
>> -	depends on BATMAN_ADV && INET && !(BRIDGE=m && BATMAN_ADV=y)
>> +	depends on BATMAN_ADV && INET && !(BRIDGE=m && BATMAN_ADV=y) && IPV4
>>  	default y
>>  	help
>>  	  This option enables the multicast optimisation which aims to
>> diff --git a/net/bridge/Kconfig b/net/bridge/Kconfig
>> index 318715c8fc9b..c7737d3ebac8 100644
>> --- a/net/bridge/Kconfig
>> +++ b/net/bridge/Kconfig
>> @@ -36,7 +36,7 @@ config BRIDGE
>>  config BRIDGE_IGMP_SNOOPING
>>  	bool "IGMP/MLD snooping"
>>  	depends on BRIDGE
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	default y
>>  	help
>>  	  If you say Y here, then the Ethernet bridge will be able selectively
>> diff --git a/net/bridge/netfilter/Kconfig b/net/bridge/netfilter/Kconfig
>> index 4fd5a6ea26b4..31e388ce503f 100644
>> --- a/net/bridge/netfilter/Kconfig
>> +++ b/net/bridge/netfilter/Kconfig
>> @@ -28,6 +28,7 @@ endif # NF_TABLES_BRIDGE
>>  config NF_CONNTRACK_BRIDGE
>>  	tristate "IPv4/IPV6 bridge connection tracking support"
>>  	depends on NF_CONNTRACK
>> +	depends on IPV4 || !INET
>>  	default n
>>  	help
>>  	  Connection tracking keeps a record of what packets have passed
>> @@ -188,7 +189,7 @@ config BRIDGE_EBT_VLAN
>>  #
>>  config BRIDGE_EBT_ARPREPLY
>>  	tristate "ebt: arp reply target support"
>> -	depends on BRIDGE_NF_EBTABLES && INET
>> +	depends on BRIDGE_NF_EBTABLES && INET && IPV4
>>  	help
>>  	  This option adds the arp reply target, which allows
>>  	  automatically sending arp replies to arp requests.
>> diff --git a/net/ipv4/Kconfig b/net/ipv4/Kconfig
>> index 3545fb0a045b..f34e31f06c7f 100644
>> --- a/net/ipv4/Kconfig
>> +++ b/net/ipv4/Kconfig
>> @@ -2,6 +2,9 @@
>>  #
>>  # IP configuration
>>  #
>> +config IPV4
>> +	def_bool y
>> +
>>  config IP_MULTICAST
>>  	bool "IP: multicasting"
>>  	help
>> @@ -62,7 +65,7 @@ config IP_FIB_TRIE_STATS
>>  
>>  config IP_MULTIPLE_TABLES
>>  	bool "IP: policy routing"
>> -	depends on IP_ADVANCED_ROUTER
>> +	depends on IPV4 && IP_ADVANCED_ROUTER
>>  	select FIB_RULES
>>  	help
>>  	  Normally, a router decides what to do with a received packet based
>> @@ -105,6 +108,7 @@ config IP_ROUTE_CLASSID
>>  
>>  config IP_PNP
>>  	bool "IP: kernel level autoconfiguration"
>> +	depends on IPV4
>>  	help
>>  	  This enables automatic configuration of IP addresses of devices and
>>  	  of the routing table during kernel boot, based on either information
>> @@ -161,6 +165,7 @@ config IP_PNP_RARP
>>  
>>  config NET_IPIP
>>  	tristate "IP: tunneling"
>> +	depends on IPV4
>>  	select INET_TUNNEL
>>  	select NET_IP_TUNNEL
>>  	help
>> @@ -185,12 +190,14 @@ config NET_IPGRE_DEMUX
>>  
>>  config NET_IP_TUNNEL
>>  	tristate
>> +	depends on IPV4
>>  	select DST_CACHE
>>  	select GRO_CELLS
>>  	default n
>>  
>>  config NET_IPGRE
>>  	tristate "IP: GRE tunnels over IP"
>> +	depends on IPV4
>>  	depends on NET_IPGRE_DEMUX
>>  	select NET_IP_TUNNEL
>>  	help
>> @@ -219,7 +226,7 @@ config IP_MROUTE_COMMON
>>  
>>  config IP_MROUTE
>>  	bool "IP: multicast routing"
>> -	depends on IP_MULTICAST
>> +	depends on IP_MULTICAST && IPV4
>>  	select IP_MROUTE_COMMON
>>  	help
>>  	  This is used if you want your machine to act as a router for IP
>> @@ -267,6 +274,7 @@ config IP_PIMSM_V2
>>  
>>  config SYN_COOKIES
>>  	bool "IP: TCP syncookie support"
>> +	depends on IPV4
>>  	help
>>  	  Normal TCP/IP networking is open to an attack known as "SYN
>>  	  flooding". This denial-of-service attack prevents legitimate remote
>> @@ -303,6 +311,7 @@ config SYN_COOKIES
>>  
>>  config NET_IPVTI
>>  	tristate "Virtual (secure) IP: tunneling"
>> +	depends on IPV4
>>  	select INET_TUNNEL
>>  	select NET_IP_TUNNEL
>>  	select XFRM
>> @@ -315,11 +324,13 @@ config NET_IPVTI
>>  
>>  config NET_UDP_TUNNEL
>>  	tristate
>> +	depends on IPV4
>>  	select NET_IP_TUNNEL
>>  	default n
>>  
>>  config NET_FOU
>>  	tristate "IP: Foo (IP protocols) over UDP"
>> +	depends on IPV4
>>  	select NET_UDP_TUNNEL
>>  	help
>>  	  Foo over UDP allows any IP protocol to be directly encapsulated
>> @@ -338,6 +349,7 @@ config NET_FOU_IP_TUNNELS
>>  
>>  config INET_AH
>>  	tristate "IP: AH transformation"
>> +	depends on IPV4
>>  	select XFRM_AH
>>  	help
>>  	  Support for IPsec AH (Authentication Header).
>> @@ -353,6 +365,7 @@ config INET_AH
>>  
>>  config INET_ESP
>>  	tristate "IP: ESP transformation"
>> +	depends on IPV4
>>  	select XFRM_ESP
>>  	help
>>  	  Support for IPsec ESP (Encapsulating Security Payload).
>> @@ -393,6 +406,7 @@ config INET_ESPINTCP
>>  
>>  config INET_IPCOMP
>>  	tristate "IP: IPComp transformation"
>> +	depends on IPV4
>>  	select INET_XFRM_TUNNEL
>>  	select XFRM_IPCOMP
>>  	help
>> @@ -759,7 +773,7 @@ config TCP_AO
>>  	select CRYPTO_LIB_SHA1
>>  	select CRYPTO_LIB_SHA256
>>  	select CRYPTO_LIB_UTILS
>> -	depends on 64BIT # seq-number extension needs WRITE_ONCE(u64)
>> +	depends on IPV4 && 64BIT # seq-number extension needs WRITE_ONCE(u64)
>>  	help
>>  	  TCP-AO specifies the use of stronger Message Authentication Codes (MACs),
>>  	  protects against replays for long-lived TCP connections, and
>> @@ -770,6 +784,7 @@ config TCP_AO
>>  
>>  config TCP_MD5SIG
>>  	bool "TCP: MD5 Signature Option support (RFC2385)"
>> +	depends on IPV4
>>  	select CRYPTO_LIB_MD5
>>  	select CRYPTO_LIB_UTILS
>>  	help
>> diff --git a/net/ipv4/Makefile b/net/ipv4/Makefile
>> index e8a0e9605b90..361868ad9252 100644
>> --- a/net/ipv4/Makefile
>> +++ b/net/ipv4/Makefile
>> @@ -3,18 +3,17 @@
>>  # Makefile for the Linux TCP/IP (INET) layer.
>>  #
>>  
>> -obj-y     := route.o inetpeer.o protocol.o \
>> -	     ip_input.o ip_fragment.o ip_forward.o ip_options.o \
>> -	     ip_output.o ip_sockglue.o inet_hashtables.o \
>> -	     inet_timewait_sock.o inet_connection_sock.o \
>> -	     tcp.o tcp_input.o tcp_output.o tcp_timer.o tcp_ipv4.o \
>> +obj-y     := inetpeer.o protocol.o inet_hashtables.o inet_timewait_sock.o \
>> +	     inet_connection_sock.o tcp.o tcp_input.o tcp_output.o tcp_timer.o \
>>  	     tcp_minisocks.o tcp_cong.o tcp_metrics.o tcp_fastopen.o \
>> -	     tcp_recovery.o tcp_ulp.o \
>> -	     tcp_offload.o tcp_plb.o datagram.o raw.o udp.o \
>> -	     udp_offload.o arp.o icmp.o devinet.o af_inet.o igmp.o \
>> -	     fib_frontend.o fib_semantics.o fib_trie.o fib_notifier.o \
>> -	     inet_fragment.o ping.o ip_tunnel_core.o gre_offload.o \
>> -	     metrics.o netlink.o nexthop.o udp_tunnel_stub.o
>> +	     tcp_recovery.o tcp_ulp.o tcp_offload.o tcp_plb.o raw.o udp.o \
>> +	     udp_offload.o af_inet.o inet_fragment.o ping.o ip_tunnel_core.o \
>> +	     gre_offload.o metrics.o netlink.o nexthop.o udp_tunnel_stub.o
>> +
>> +obj-$(CONFIG_IPV4) += route.o ip_input.o ip_fragment.o ip_forward.o ip_options.o \
>> +		      ip_sockglue.o tcp_ipv4.o datagram.o icmp.o arp.o devinet.o \
>> +		      igmp.o fib_notifier.o ip_output.o fib_frontend.o \
>> +		      fib_semantics.o fib_trie.o
>>  
>>  obj-$(CONFIG_NET_IP_TUNNEL) += ip_tunnel.o
>>  obj-$(CONFIG_SYSCTL) += sysctl_net_ipv4.o
>> diff --git a/net/ipv4/netfilter/Kconfig b/net/ipv4/netfilter/Kconfig
>> index 7dc9772fe2d8..ab4fa6a6d453 100644
>> --- a/net/ipv4/netfilter/Kconfig
>> +++ b/net/ipv4/netfilter/Kconfig
>> @@ -4,7 +4,7 @@
>>  #
>>  
>>  menu "IP: Netfilter Configuration"
>> -	depends on INET && NETFILTER
>> +	depends on INET && NETFILTER && IPV4
>>  
>>  config NF_DEFRAG_IPV4
>>  	tristate
>> diff --git a/net/ipv6/Kconfig b/net/ipv6/Kconfig
>> index c3806c6ac96f..f83efc1505cc 100644
>> --- a/net/ipv6/Kconfig
>> +++ b/net/ipv6/Kconfig
>> @@ -47,6 +47,7 @@ config IPV6_OPTIMISTIC_DAD
>>  config INET6_AH
>>  	tristate "IPv6: AH transformation"
>>  	select XFRM_AH
>> +	depends on IPV4
>>  	help
>>  	  Support for IPsec AH (Authentication Header).
>>  
>> @@ -61,6 +62,7 @@ config INET6_AH
>>  
>>  config INET6_ESP
>>  	tristate "IPv6: ESP transformation"
>> +	depends on IPV4
>>  	select XFRM_ESP
>>  	help
>>  	  Support for IPsec ESP (Encapsulating Security Payload).
>> @@ -101,6 +103,7 @@ config INET6_ESPINTCP
>>  
>>  config INET6_IPCOMP
>>  	tristate "IPv6: IPComp transformation"
>> +	depends on IPV4
>>  	select INET6_XFRM_TUNNEL
>>  	select XFRM_IPCOMP
>>  	help
>> @@ -111,6 +114,7 @@ config INET6_IPCOMP
>>  
>>  config IPV6_MIP6
>>  	tristate "IPv6: Mobility"
>> +	depends on IPV4
>>  	select XFRM
>>  	help
>>  	  Support for IPv6 Mobility described in RFC 3775.
>> @@ -119,6 +123,7 @@ config IPV6_MIP6
>>  
>>  config IPV6_ILA
>>  	tristate "IPv6: Identifier Locator Addressing (ILA)"
>> +	depends on IPV4
>>  	depends on NETFILTER
>>  	select DST_CACHE
>>  	select LWTUNNEL
>> @@ -149,6 +154,7 @@ config INET6_TUNNEL
>>  
>>  config IPV6_VTI
>>  	tristate "Virtual (secure) IPv6: tunneling"
>> +	depends on IPV4
>>  	select IPV6_TUNNEL
>>  	select NET_IP_TUNNEL
>>  	select XFRM
>> @@ -161,6 +167,7 @@ config IPV6_VTI
>>  
>>  config IPV6_SIT
>>  	tristate "IPv6: IPv6-in-IPv4 tunnel (SIT driver)"
>> +	depends on IPV4
>>  	select INET_TUNNEL
>>  	select NET_IP_TUNNEL
>>  	select IPV6_NDISC_NODETYPE
>> @@ -198,6 +205,7 @@ config IPV6_NDISC_NODETYPE
>>  
>>  config IPV6_TUNNEL
>>  	tristate "IPv6: IP-in-IPv6 tunnel (RFC2473)"
>> +	depends on IPV4
>>  	select INET6_TUNNEL
>>  	select DST_CACHE
>>  	select GRO_CELLS
>> @@ -209,6 +217,7 @@ config IPV6_TUNNEL
>>  
>>  config IPV6_GRE
>>  	tristate "IPv6: GRE tunnel"
>> +	depends on IPV4
>>  	select IPV6_TUNNEL
>>  	select NET_IP_TUNNEL
>>  	depends on NET_IPGRE_DEMUX
>> @@ -256,7 +265,7 @@ config IPV6_SUBTREES
>>  
>>  config IPV6_MROUTE
>>  	bool "IPv6: multicast routing"
>> -	depends on IPV6
>> +	depends on IPV4 && IPV6
>>  	select IP_MROUTE_COMMON
>>  	help
>>  	  Support for IPv6 multicast forwarding.
>> @@ -285,7 +294,7 @@ config IPV6_PIMSM_V2
>>  
>>  config IPV6_SEG6_LWTUNNEL
>>  	bool "IPv6: Segment Routing Header encapsulation support"
>> -	depends on IPV6
>> +	depends on IPV4 && IPV6
>>  	select LWTUNNEL
>>  	select DST_CACHE
>>  	select IPV6_MULTIPLE_TABLES
>> @@ -316,7 +325,7 @@ config IPV6_SEG6_BPF
>>  
>>  config IPV6_RPL_LWTUNNEL
>>  	bool "IPv6: RPL Source Routing Header support"
>> -	depends on IPV6
>> +	depends on IPV4 && IPV6
>>  	select LWTUNNEL
>>  	select DST_CACHE
>>  	help
>> @@ -327,7 +336,7 @@ config IPV6_RPL_LWTUNNEL
>>  
>>  config IPV6_IOAM6_LWTUNNEL
>>  	bool "IPv6: IOAM Pre-allocated Trace insertion support"
>> -	depends on IPV6
>> +	depends on IPV4 && IPV6
>>  	select LWTUNNEL
>>  	select DST_CACHE
>>  	help
>> diff --git a/net/ipv6/netfilter/Kconfig b/net/ipv6/netfilter/Kconfig
>> index 81daf82ddc2d..f99a2176bf3d 100644
>> --- a/net/ipv6/netfilter/Kconfig
>> +++ b/net/ipv6/netfilter/Kconfig
>> @@ -4,7 +4,7 @@
>>  #
>>  
>>  menu "IPv6: Netfilter Configuration"
>> -	depends on INET && IPV6 && NETFILTER
>> +	depends on INET && IPV6 && NETFILTER && IPV4
>>  
>>  # old sockopt interface and eval loop
>>  config IP6_NF_IPTABLES_LEGACY
>> diff --git a/net/l2tp/Kconfig b/net/l2tp/Kconfig
>> index 0de178d5baba..e92cf6d94135 100644
>> --- a/net/l2tp/Kconfig
>> +++ b/net/l2tp/Kconfig
>> @@ -5,7 +5,7 @@
>>  
>>  menuconfig L2TP
>>  	tristate "Layer Two Tunneling Protocol (L2TP)"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select NET_UDP_TUNNEL
>>  	help
>>  	  Layer Two Tunneling Protocol
>> diff --git a/net/mptcp/Kconfig b/net/mptcp/Kconfig
>> index be71fc9b4638..c5b660fdda4c 100644
>> --- a/net/mptcp/Kconfig
>> +++ b/net/mptcp/Kconfig
>> @@ -1,7 +1,7 @@
>>  
>>  config MPTCP
>>  	bool "MPTCP: Multipath TCP"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select SKB_EXTENSIONS
>>  	select CRYPTO_LIB_SHA256
>>  	select CRYPTO_LIB_UTILS
>> diff --git a/net/netfilter/Kconfig b/net/netfilter/Kconfig
>> index 09874c26fd13..857af95fbb48 100644
>> --- a/net/netfilter/Kconfig
>> +++ b/net/netfilter/Kconfig
>> @@ -1,6 +1,6 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  menu "Core Netfilter Configuration"
>> -	depends on INET && NETFILTER
>> +	depends on INET && IPV4 && NETFILTER
>>  
>>  config NETFILTER_INGRESS
>>  	bool "Netfilter ingress support"
>> diff --git a/net/netfilter/ipset/Kconfig b/net/netfilter/ipset/Kconfig
>> index 6c4d54758106..e6537c842a45 100644
>> --- a/net/netfilter/ipset/Kconfig
>> +++ b/net/netfilter/ipset/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  menuconfig IP_SET
>>  	tristate "IP set support"
>> -	depends on INET && NETFILTER
>> +	depends on INET && IPV4 && NETFILTER
>>  	select NETFILTER_NETLINK
>>  	help
>>  	  This option adds IP set support to the kernel.
>> diff --git a/net/netfilter/ipvs/Kconfig b/net/netfilter/ipvs/Kconfig
>> index 7724cb44e6de..fb09218d84d0 100644
>> --- a/net/netfilter/ipvs/Kconfig
>> +++ b/net/netfilter/ipvs/Kconfig
>> @@ -4,7 +4,7 @@
>>  #
>>  menuconfig IP_VS
>>  	tristate "IP virtual server support"
>> -	depends on INET && NETFILTER
>> +	depends on INET && NETFILTER && IPV4
>>  	depends on (NF_CONNTRACK || NF_CONNTRACK=n)
>>  	help
>>  	  IP Virtual Server support will let you build a high-performance
>> diff --git a/net/rds/Kconfig b/net/rds/Kconfig
>> index f007730aa2bb..af5632b37dd7 100644
>> --- a/net/rds/Kconfig
>> +++ b/net/rds/Kconfig
>> @@ -17,6 +17,7 @@ config RDS_RDMA
>>  config RDS_TCP
>>  	tristate "RDS over TCP"
>>  	depends on RDS
>> +	depends on IPV4
>>  	depends on IPV6 || !IPV6
>>  	help
>>  	  Allow RDS to use TCP as a transport.
> WRT the rds changes:
> Acked-by: Allison Henderson <achender@kernel.org>
> 
> Thanks!
> Allison
> 
>> diff --git a/net/rxrpc/Kconfig b/net/rxrpc/Kconfig
>> index 2cebb666dc07..2029d2d1065f 100644
>> --- a/net/rxrpc/Kconfig
>> +++ b/net/rxrpc/Kconfig
>> @@ -5,7 +5,7 @@
>>  
>>  config AF_RXRPC
>>  	tristate "RxRPC session sockets"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select CRYPTO
>>  	select CRYPTO_LIB_DES if RXKAD
>>  	select KEYS
>> diff --git a/net/sched/Kconfig b/net/sched/Kconfig
>> index 6ddff028b81a..bb782822c3fb 100644
>> --- a/net/sched/Kconfig
>> +++ b/net/sched/Kconfig
>> @@ -807,7 +807,7 @@ config NET_ACT_SKBEDIT
>>  
>>  config NET_ACT_CSUM
>>  	tristate "Checksum Updating"
>> -	depends on NET_CLS_ACT && INET
>> +	depends on NET_CLS_ACT && INET && IPV4
>>  	select NET_CRC32C
>>  	help
>>  	  Say Y here to update some common checksum after some direct
>> diff --git a/net/sctp/Kconfig b/net/sctp/Kconfig
>> index fc989a3791b3..eb3e2bf1ec3a 100644
>> --- a/net/sctp/Kconfig
>> +++ b/net/sctp/Kconfig
>> @@ -5,7 +5,7 @@
>>  
>>  menuconfig IP_SCTP
>>  	tristate "The SCTP Protocol"
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select CRYPTO_LIB_SHA1
>>  	select CRYPTO_LIB_SHA256
>>  	select CRYPTO_LIB_UTILS
>> diff --git a/net/smc/Kconfig b/net/smc/Kconfig
>> index 277ef504bc26..faac6586b848 100644
>> --- a/net/smc/Kconfig
>> +++ b/net/smc/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config SMC
>>  	tristate "SMC socket protocol family"
>> -	depends on INET && INFINIBAND && DIBS
>> +	depends on INET && IPV4 && INFINIBAND && DIBS
>>  	help
>>  	  SMC-R provides a "sockets over RDMA" solution making use of
>>  	  RDMA over Converged Ethernet (RoCE) technology to upgrade
>> diff --git a/net/sunrpc/Kconfig b/net/sunrpc/Kconfig
>> index e7808e5714dc..58e6f6db3100 100644
>> --- a/net/sunrpc/Kconfig
>> +++ b/net/sunrpc/Kconfig
>> @@ -1,7 +1,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-only
>>  config SUNRPC
>>  	tristate
>> -	depends on MULTIUSER
>> +	depends on MULTIUSER && IPV4
>>  
>>  config SUNRPC_GSS
>>  	tristate
>> diff --git a/net/tipc/Kconfig b/net/tipc/Kconfig
>> index 18f62135e47b..2db479597c79 100644
>> --- a/net/tipc/Kconfig
>> +++ b/net/tipc/Kconfig
>> @@ -30,6 +30,7 @@ config TIPC_MEDIA_IB
>>  config TIPC_MEDIA_UDP
>>  	bool "IP/UDP media type support"
>>  	depends on TIPC
>> +	depends on IPV4
>>  	select NET_UDP_TUNNEL
>>  	default y
>>  	help
>> diff --git a/net/xfrm/Kconfig b/net/xfrm/Kconfig
>> index 4a62817a88f8..203188b05be4 100644
>> --- a/net/xfrm/Kconfig
>> +++ b/net/xfrm/Kconfig
>> @@ -4,7 +4,7 @@
>>  #
>>  config XFRM
>>  	bool
>> -	depends on INET
>> +	depends on INET && IPV4
>>  	select GRO_CELLS
>>  	select SKB_EXTENSIONS
>>  
>> @@ -13,6 +13,7 @@ config XFRM_OFFLOAD
>>  
>>  config XFRM_ALGO
>>  	tristate
>> +	depends on IPV4
>>  	select XFRM
>>  	select CRYPTO
>>  	select CRYPTO_AEAD
>> @@ -23,6 +24,7 @@ if INET
>>  config XFRM_USER
>>  	tristate "Transformation user configuration interface"
>>  	select XFRM_ALGO
>> +	depends on IPV4
>>  	help
>>  	  Support for Transformation(XFRM) user configuration interface
>>  	  like IPsec used by native Linux tools.
>> @@ -42,7 +44,7 @@ config XFRM_USER_COMPAT
>>  
>>  config XFRM_INTERFACE
>>  	tristate "Transformation virtual interface"
>> -	depends on XFRM && IPV6
>> +	depends on XFRM && IPV4 && IPV6
>>  	help
>>  	  This provides a virtual interface to route IPsec traffic.
>>  
>> @@ -83,6 +85,7 @@ config XFRM_STATISTICS
>>  # RFC 8221 lists as MUST be implemented.
>>  config XFRM_AH
>>  	tristate
>> +	depends on IPV4
>>  	select XFRM_ALGO
>>  	select CRYPTO
>>  	select CRYPTO_HMAC
>> @@ -92,6 +95,7 @@ config XFRM_AH
>>  # algorithms that RFC 8221 lists as MUST be implemented.
>>  config XFRM_ESP
>>  	tristate
>> +	depends on IPV4
>>  	select XFRM_ALGO
>>  	select CRYPTO
>>  	select CRYPTO_AES
>> @@ -105,12 +109,14 @@ config XFRM_ESP
>>  
>>  config XFRM_IPCOMP
>>  	tristate
>> +	depends on IPV4
>>  	select XFRM_ALGO
>>  	select CRYPTO
>>  	select CRYPTO_DEFLATE
>>  
>>  config NET_KEY
>>  	tristate "PF_KEY sockets (deprecated)"
>> +	depends on IPV4
>>  	select XFRM_ALGO
>>  	help
>>  	  PF_KEYv2 socket family, compatible to KAME ones.
>> diff --git a/security/smack/Kconfig b/security/smack/Kconfig
>> index 5a8dfad469c3..b4e6d0168bd1 100644
>> --- a/security/smack/Kconfig
>> +++ b/security/smack/Kconfig
>> @@ -3,6 +3,7 @@ config SECURITY_SMACK
>>  	bool "Simplified Mandatory Access Control Kernel Support"
>>  	depends on NET
>>  	depends on INET
>> +	depends on IPV4
>>  	depends on SECURITY
>>  	select NETLABEL
>>  	select SECURITY_NETWORK
> 

