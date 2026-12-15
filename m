Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332853;
	b=WqoBWsipT8kq13MP1EI7Fq4UfV1EeyYOUGfrzBr1jrlssJu4JC3CkhrDDP3HbJ/PmRXW
	 f1aOIW8zW+gA9NBvSi3rG3MW7/tB2d8XeWK5EuXW6eb3v3m2eXUN7JfBAzh2mGpy/jSa0
	 NM2MCmqp7yucsqf2OIrYrr0sUWGyvy3zimZOLrzUxE4ib7d+41bdLcwiOaA9j6HI9M4LZ
	 s5/72qNu5UU47r2nY2ssyu3YG6nWJ7b5HZOZxny/omNykUJNVtvEE5luas4ycFv4FN8at
	 L2XGjWQ9/9ZVcY3L4PuT+cqhuQ3q9qx+s4vfGIJj/d93b1YrcYx3//HRDJ4ROSAe8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332853;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hsfYVVb1KMiUI5Vy1r/QI0lPEGaTL3ffWxzc4fNQF18=;
	b=epaL/I58XihbwhuYOKg/oNbw3BhDU85069kOtpZ7loYVQWpfoPee4jBKseqIaGuomVqZ
	 g5tim47l1EEa4DObMhgDr1oC62sIxoip6LE47eH6HZcwddX0fsqz0Pu2E3IaAPdLoAXgU
	 6011u746u2/MUJm5JAGVp9vtKPXmwZaJDlBQ8BPleIPZ5YD2NF5/4VmRiIcv1u+gwx3kO
	 6R+IO8Gp0dp0aN2Feso/pxyjYJ1AfNnYg2vxuTx65DwCyJdTOUbAVAs6qB8wgxtcDnHX5
	 qHvQ5u2mFSc4qTsUwOVlF9uajTL0uUka/oyfMPyYMzhpimPxSl3ErO2JIpHrdjeYTvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wI1ENSci;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3B1606A321;
	Tue, 15 Dec 2026 11:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3B1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wI1ENSci
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797332862; x=1828868862;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1sdVqwMppmg4W+WTKQmIlSxQgUwpNJSqwij64oyyCyA=;
  b=wI1ENSci+Iyscw/HfgOHAzZi9Rpt2wP5RR7kIJ2b2/Ai9ncid5nwAgRD
   dnutKUgV8IuVvdPAYSSpgDAkAYw1ndWt7u3KopqAky+DfxCN0TVgXswiR
   +ExbjDxgZyCbyJt5DYrQVIYzjcslM9UHHVXlsvTGPo4TtsEK71gsAZc6U
   +Pe0OUbB2cQyFZffhqlqsG+QiGXXM9StIjSoPIRhHSk+90ft3HepjS/0Y
   6JeYugkb1S+asUE986ObnINMrBmGyt1qAkxBHz0DnzKK5xaYa6E4ix1GC
   J4jt9OWnontH4r+tKMv1qPFHyUqYz2XtBXMhNY0LOva2t10IzjWqm6mdr
   g==;
X-CSE-ConnectionGUID: SWwYkNJpSJiNbrtXfX3wiA==
X-CSE-MsgGUID: u2WfkEN+RH+HJjZjkpY3dw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="67927066"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 04:07:38 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 04:07:28 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 04:07:08 -0700
Date: Tue, 15 Dec 2026 12:07:08 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Fernando Fernandez Mancera <fmancera@suse.de>
CC: <netdev@vger.kernel.org>, <davem@davemloft.net>, <kuba@kernel.org>,
	<edumazet@kernel.org>, <pabeni@redhat.com>, <horms@kernel.org>, Chuck Lever
	<cel@kernel.org>, Allison Henderson <achender@kernel.org>, Andy Moreton
	<andy.moreton@amd.com>, "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Nagamani PV <nagamani@linux.ibm.com>, Jason Gunthorpe <jgg@ziepe.ca>, "Leon
 Romanovsky" <leon@kernel.org>, Zhu Yanjun <zyjzyj2000@gmail.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Tony Nguyen <anthony.l.nguyen@intel.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, Elad Nachman <eladv6@gmail.com>,
	Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, "Mark
 Bloch" <mbloch@nvidia.com>, Ido Schimmel <idosch@nvidia.com>, Petr Machata
	<petrm@nvidia.com>, Steen Hegelund <Steen.Hegelund@microchip.com>,
	<UNGLinuxDriver@microchip.com>, Jiri Pirko <jiri@resnulli.us>, Alex Austin
	<alex.austin@amd.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Arend van Spriel
	<arend.vanspriel@broadcom.com>, Miri Korenblit
	<miriam.rachel.korenblit@intel.com>, Keith Busch <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg
	<sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, Alexandra Winter
	<wintera@linux.ibm.com>, Aswin Karuvally <aswin@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, "Varun
 Prakash" <varun@chelsio.com>, "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner
	<brauner@kernel.org>, Jan Kara <jack@suse.cz>, David Howells
	<dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>, "Trond
 Myklebust" <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Jeff
 Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, Olga Kornievskaia
	<okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey
	<tom@talpey.com>, Willem de Bruijn <willemb@google.com>, Marek Lindner
	<marek.lindner@mailbox.org>, Simon Wunderlich <sw@simonwunderlich.de>,
	Antonio Quartulli <antonio@mandelbit.com>, Sven Eckelmann
	<sven@narfation.org>, Nikolay Aleksandrov <razor@blackwall.org>, "Pablo Neira
 Ayuso" <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter
	<phil@nwl.cc>, Mat Martineau <martineau@kernel.org>, Geliang Tang
	<geliang@kernel.org>, Julian Anastasov <ja@ssi.bg>, Jamal Hadi Salim
	<jhs@mojatatu.com>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "Xin
 Long" <lucien.xin@gmail.com>, "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li
	<dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>, Jon Maloy <jmaloy@redhat.com>, "Tung Quang
 Nguyen" <tung.quang.nguyen@est.tech>, Steffen Klassert
	<steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>,
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, Qingfang Deng
	<qingfang.deng@linux.dev>, Julian Braha <julianbraha@gmail.com>, "Ethan
 Nelson-Moore" <enelsonmoore@gmail.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, David Disseldorp <ddiss@suse.de>, Eric Biggers
	<ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, Tim Fuechsel
	<t.fuechsel@gmx.de>, Martin KaFai Lau <martin.lau@kernel.org>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, Amery Hung <ameryhung@gmail.com>, Alyssa Ross
	<hi@alyssa.is>, <linux-rdma@vger.kernel.org>,
	<intel-wired-lan@lists.osuosl.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-net-drivers@amd.com>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-wireless@vger.kernel.org>, <brcm80211@lists.linux.dev>,
	<brcm80211-dev-list.pdl@broadcom.com>, <linux-nvme@lists.infradead.org>,
	<linux-s390@vger.kernel.org>, <linux-scsi@vger.kernel.org>,
	<target-devel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	<linux-afs@lists.infradead.org>, <linux-nfs@vger.kernel.org>,
	<b.a.t.m.a.n@lists.open-mesh.org>, <bridge@lists.linux.dev>,
	<netfilter-devel@vger.kernel.org>, <coreteam@netfilter.org>,
	<mptcp@lists.linux.dev>, <lvs-devel@vger.kernel.org>,
	<rds-devel@oss.oracle.com>, <linux-sctp@vger.kernel.org>,
	<tipc-discussion@lists.sourceforge.net>, <ipsec@lists.linux.dev>,
	<linux-security-module@vger.kernel.org>
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to
 decouple the IPv4 stack
Message-ID: <20261215110708.oos2kjh4jsl7okur@DEN-DL-M70577>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>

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
> Acked-by: Allison Henderson <achender@kernel.org> # rds
> Acked-by: Andy Moreton <andy.moreton@amd.com> # sfc
> Acked-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>  # mptcp
> Reviewed-by: Nagamani PV <nagamani@linux.ibm.com> # s390
> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>

[..]

> --- a/drivers/net/ethernet/microchip/sparx5/Kconfig
> +++ b/drivers/net/ethernet/microchip/sparx5/Kconfig
> @@ -6,6 +6,7 @@ config SPARX5_SWITCH
>  	depends on ARCH_SPARX5 || ARCH_LAN969X || COMPILE_TEST
>  	depends on PTP_1588_CLOCK_OPTIONAL
>  	depends on BRIDGE || BRIDGE=n
> +	depends on IPV4 || !INET
>  	select PHYLINK
>  	select PHY_SPARX5_SERDES
>  	select RESET_CONTROLLER

Acked-by: Daniel Machon <daniel.machon@microchip.com>
