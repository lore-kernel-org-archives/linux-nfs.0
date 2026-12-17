Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494939;
	b=Vjuigjk861dioIgDDrHUQwfaEUS0naeSbXGloj+5B10TNnLuHDYLzn2qxT0A57hdUuVt
	 gJTironoiTXITQI5iZFIn88T1+wRLrxeKJZFlci2qTsu16F+S99DCFNgC+ym6F106G2zv
	 IVIo0FNJ7NV2SngBBcOTga0dVZuLiL3Q5gTHU3Lcdeu5q22bSxieN1FaTctm52JCax4uk
	 /7xMO1c+7Noinn8ZP7+CX6NgRK/Xt3eVy9vSbvazy0Q8pQ9vHho+HqF+wPnwDymwb2VQu
	 4CMI75aAr+NzADBa1GrpK2aVGyU4cuRXsN3GgIYC1u8BSmabgkRafvCdRh/PoyWsXuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=krhkx6wY7zQ7pcXuHtj+Az1PP+rKbt0sLzyFT+gYxnI=;
	b=bLUY3QbcYITtg2RyEtep4N+duPS9fNKkC/c+4AInTjsGxXXQXVHS1sC1G+5P5PQXJfB6
	 UGwUabxH/dbyCyhvGhBCunLWpdRYK7PgCOVcPyOm27SjX1Or3QJpMMNiOFUQQlKI8xfr8
	 Zoc30rpRy/+WPwpUNXQOLEb1kX0QmAHmGWUduv3GEUHHyLbF+OLVviSXi+FgftlcP++NT
	 4WStC4MKrPdPrkjK420YvEKITznzWjlcH6JlKsTzQGMwxpLaGviL51jM5xd3Emp7E2v2K
	 QWTDfTPHga4ngWxbfNcuuRDn5WmMXSqJQZAMe/VgaiRS0pu3LVXh9JEyeljFHjFuSCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y3y4fjdM;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA88606A31D;
	Thu, 17 Dec 2026 08:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y3y4fjdM
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH80R3X2065965;
	Thu, 17 Dec 2026 08:08:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=krhkx6
	wY7zQ7pcXuHtj+Az1PP+rKbt0sLzyFT+gYxnI=; b=Y3y4fjdMTCloawZ1zoPvbP
	o6xKoQaJHU8QrAhUT+y/h2AELKn/6ksFKhmj/ffQVlDsfhP/Uj1m0GdeysxxfrOu
	H9jmUQdW9XOvfBKED5azujFxENUVZMyHQc4fi+HSd2pSIMk+CTOb009d+jlrhdS6
	bR0Gy/XBScbtpje4L/BnIUxuF3aYZQu/tQJ2FrGLXKPPFoo6mlqdBuCIWz9Fknm8
	ENFTRqwcle5KAL9QOqOQB25zJxMKkYMwra0++0m3PN5rN5YKnn5R/t7jJDk7FooE
	/oy0WVqESvi/cgq4LLeM5hS94p+omae84J3DNBrad2QUhcSTHA3/maM/B+awIctQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpxmjs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 08:08:20 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7nKsS2617463;
	Thu, 17 Dec 2026 08:08:19 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k3949j-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 08:08:19 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BH88HWK30933376
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 08:08:18 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5317158062;
	Thu, 17 Dec 2026 08:08:17 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C27858056;
	Thu, 17 Dec 2026 08:07:42 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 08:07:41 +0000 (GMT)
Message-ID: <93ed780c-814b-448c-afec-b776c4bff95e@linux.ibm.com>
Date: Thu, 17 Dec 2026 13:37:40 +0530
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to decouple
 the IPv4 stack
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
        pabeni@redhat.com, horms@kernel.org, Chuck Lever <cel@kernel.org>,
        Allison Henderson <achender@kernel.org>,
        Andy Moreton
 <andy.moreton@amd.com>,
        "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
        Nagamani PV <nagamani@linux.ibm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
        Leon Romanovsky <leon@kernel.org>, Zhu Yanjun <zyjzyj2000@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Tony Nguyen
 <anthony.l.nguyen@intel.com>,
        Przemek Kitszel
 <przemyslaw.kitszel@intel.com>,
        Elad Nachman <eladv6@gmail.com>, Saeed Mahameed <saeedm@nvidia.com>,
        Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
        Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
        Steen Hegelund <Steen.Hegelund@microchip.com>,
        Daniel Machon <daniel.machon@microchip.com>,
        UNGLinuxDriver@microchip.com, Jiri Pirko <jiri@resnulli.us>,
        Alex Austin <alex.austin@amd.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Arend van Spriel <arend.vanspriel@broadcom.com>,
        Miri Korenblit <miriam.rachel.korenblit@intel.com>,
        Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Alexandra Winter
 <wintera@linux.ibm.com>,
        Aswin Karuvally <aswin@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Varun Prakash <varun@chelsio.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Alexander Viro <viro@zeniv.linux.org.uk>,
        Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
        David Howells <dhowells@redhat.com>,
        Marc Dionne <marc.dionne@auristor.com>,
        Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
        Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
        Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
        Tom Talpey <tom@talpey.com>, Willem de Bruijn <willemb@google.com>,
        Marek Lindner <marek.lindner@mailbox.org>,
        Simon Wunderlich <sw@simonwunderlich.de>,
        Antonio Quartulli <antonio@mandelbit.com>,
        Sven Eckelmann <sven@narfation.org>,
        Nikolay Aleksandrov <razor@blackwall.org>,
        Pablo Neira Ayuso <pablo@netfilter.org>,
        Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
        Mat Martineau <martineau@kernel.org>,
        Geliang Tang <geliang@kernel.org>, Julian Anastasov <ja@ssi.bg>,
        Jamal Hadi Salim <jhs@mojatatu.com>,
        Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
        Xin Long <lucien.xin@gmail.com>,
        "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Mahanta Jambigi
 <mjambigi@linux.ibm.com>,
        Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        Jon Maloy <jmaloy@redhat.com>,
        Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
        Steffen Klassert <steffen.klassert@secunet.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        Casey Schaufler <casey@schaufler-ca.com>,
        Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
        "Serge E. Hallyn" <serge@hallyn.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        Julian Braha
 <julianbraha@gmail.com>,
        Ethan Nelson-Moore <enelsonmoore@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        David Disseldorp <ddiss@suse.de>, Eric Biggers <ebiggers@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, Tim Fuechsel <t.fuechsel@gmx.de>,
        Martin KaFai Lau <martin.lau@kernel.org>,
        Kuniyuki Iwashima <kuniyu@google.com>,
        Amery Hung <ameryhung@gmail.com>, Alyssa Ross <hi@alyssa.is>,
        linux-rdma@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-arm-kernel@lists.infradead.org, linux-net-drivers@amd.com,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
        brcm80211-dev-list.pdl@broadcom.com, linux-nvme@lists.infradead.org,
        linux-s390@vger.kernel.org, linux-scsi@vger.kernel.org,
        target-devel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
        linux-afs@lists.infradead.org, linux-nfs@vger.kernel.org,
        b.a.t.m.a.n@lists.open-mesh.org, bridge@lists.linux.dev,
        netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
        mptcp@lists.linux.dev, lvs-devel@vger.kernel.org,
        rds-devel@oss.oracle.com, linux-sctp@vger.kernel.org,
        tipc-discussion@lists.sourceforge.net, ipsec@lists.linux.dev,
        linux-security-module@vger.kernel.org
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 4bU_DOekFyXfVAek7nX8AUOzyfGi-Mvw
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b239874 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=6F7geGFvSPRQP7xLMPEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMSBTYWx0ZWRfX4OASHhVTdkaU
 8YoC8WAwetDyNaX47Hs8CmcSmT0d9rJHaoa+KPWxgMKtBK8yaPyf464qyJQuk+NNIk4QTm9FiaL
 l3353kI7BDwsvvbQvqJSSl95dX/3BCE=
X-Proofpoint-ORIG-GUID: 4bU_DOekFyXfVAek7nX8AUOzyfGi-Mvw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMSBTYWx0ZWRfX2mS0L1f0vD7v
 RffnqFdMmA4tcALoYyOSWYXMWoIAl16aPfYCmukzg1uETwu0DZ38xeFrVdR0H0uGizCIshBbjmc
 dYq8Xnz63NdFyhP08pVOJbR50mTOoM4qGuFVkTXapNSuGE7fJCU3FgK0lzvCs8836CSWoxWnw4w
 rfOg6YAYykP0A6k/TxmPWnEYmuazx6nSOKSiE9Tj+5rKuOwPpLlNQh5J9SzfMHN676eFNg74D7U
 KtSiCocEFehyWtgSOupabnDnqpzksGqcQlS5dUIKAVRjEYaUNK9VRX9f+ZW5AdwVb71qzJ7+zbJ
 +yg3vjygd4AnVCSwUzBRxq87CtPxh3gJRpbc0bsdGblDZ4O80wNvFuN97Ucehr7IdvdDnvDPyeA
 m6bP28aNnzRRExrGq1AoHIRWpAhdkPRFGDIZDOtYt3Sf7vt7RCRoH50qK63VZTFL53Q9i6sjX6C
 4EcT14MWDDtDDwK2XiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170031



On 13/12/26 7:54 pm, Fernando Fernandez Mancera wrote:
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

[..]

> diff --git a/net/smc/Kconfig b/net/smc/Kconfig
> index 277ef504bc26..faac6586b848 100644
> --- a/net/smc/Kconfig
> +++ b/net/smc/Kconfig
> @@ -1,7 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  config SMC
>  	tristate "SMC socket protocol family"
> -	depends on INET && INFINIBAND && DIBS
> +	depends on INET && IPV4 && INFINIBAND && DIBS
>  	help
>  	  SMC-R provides a "sockets over RDMA" solution making use of
>  	  RDMA over Converged Ethernet (RoCE) technology to upgrade

For the SMC part:
Acked-by: Sidraya Jayagond <sidraya@linux.ibm.com>

> diff --git a/net/sunrpc/Kconfig b/net/sunrpc/Kconfig
> index e7808e5714dc..58e6f6db3100 100644
> --- a/net/sunrpc/Kconfig
> +++ b/net/sunrpc/Kconfig
> @@ -1,7 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  config SUNRPC
>  	tristate
> -	depends on MULTIUSER
> +	depends on MULTIUSER && IPV4
>  
>  config SUNRPC_GSS
>  	tristate
> diff --git a/net/tipc/Kconfig b/net/tipc/Kconfig
> index 18f62135e47b..2db479597c79 100644
> --- a/net/tipc/Kconfig
> +++ b/net/tipc/Kconfig
> @@ -30,6 +30,7 @@ config TIPC_MEDIA_IB
>  config TIPC_MEDIA_UDP
>  	bool "IP/UDP media type support"
>  	depends on TIPC
> +	depends on IPV4
>  	select NET_UDP_TUNNEL
>  	default y
>  	help
> diff --git a/net/xfrm/Kconfig b/net/xfrm/Kconfig
> index 4a62817a88f8..203188b05be4 100644
> --- a/net/xfrm/Kconfig
> +++ b/net/xfrm/Kconfig
> @@ -4,7 +4,7 @@
>  #
>  config XFRM
>  	bool
> -	depends on INET
> +	depends on INET && IPV4
>  	select GRO_CELLS
>  	select SKB_EXTENSIONS
>  
> @@ -13,6 +13,7 @@ config XFRM_OFFLOAD
>  
>  config XFRM_ALGO
>  	tristate
> +	depends on IPV4
>  	select XFRM
>  	select CRYPTO
>  	select CRYPTO_AEAD
> @@ -23,6 +24,7 @@ if INET
>  config XFRM_USER
>  	tristate "Transformation user configuration interface"
>  	select XFRM_ALGO
> +	depends on IPV4
>  	help
>  	  Support for Transformation(XFRM) user configuration interface
>  	  like IPsec used by native Linux tools.
> @@ -42,7 +44,7 @@ config XFRM_USER_COMPAT
>  
>  config XFRM_INTERFACE
>  	tristate "Transformation virtual interface"
> -	depends on XFRM && IPV6
> +	depends on XFRM && IPV4 && IPV6
>  	help
>  	  This provides a virtual interface to route IPsec traffic.
>  
> @@ -83,6 +85,7 @@ config XFRM_STATISTICS
>  # RFC 8221 lists as MUST be implemented.
>  config XFRM_AH
>  	tristate
> +	depends on IPV4
>  	select XFRM_ALGO
>  	select CRYPTO
>  	select CRYPTO_HMAC
> @@ -92,6 +95,7 @@ config XFRM_AH
>  # algorithms that RFC 8221 lists as MUST be implemented.
>  config XFRM_ESP
>  	tristate
> +	depends on IPV4
>  	select XFRM_ALGO
>  	select CRYPTO
>  	select CRYPTO_AES
> @@ -105,12 +109,14 @@ config XFRM_ESP
>  
>  config XFRM_IPCOMP
>  	tristate
> +	depends on IPV4
>  	select XFRM_ALGO
>  	select CRYPTO
>  	select CRYPTO_DEFLATE
>  
>  config NET_KEY
>  	tristate "PF_KEY sockets (deprecated)"
> +	depends on IPV4
>  	select XFRM_ALGO
>  	help
>  	  PF_KEYv2 socket family, compatible to KAME ones.
> diff --git a/security/smack/Kconfig b/security/smack/Kconfig
> index 5a8dfad469c3..b4e6d0168bd1 100644
> --- a/security/smack/Kconfig
> +++ b/security/smack/Kconfig
> @@ -3,6 +3,7 @@ config SECURITY_SMACK
>  	bool "Simplified Mandatory Access Control Kernel Support"
>  	depends on NET
>  	depends on INET
> +	depends on IPV4
>  	depends on SECURITY
>  	select NETLABEL
>  	select SECURITY_NETWORK

