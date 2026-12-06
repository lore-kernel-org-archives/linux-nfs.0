Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796519716;
	b=OYgo/KKd1OneHTRaCzZOEB6Jz4rhw/nKrgrwEV/2jSTsJUKj82wCVijwusyRQ/kmFwa6
	 pRMFvrQOD33qdn4kO8Exz7VkZqYp3J9HypnbGr8AqgeUr+qrVAyUivr+J/GKQ32s1VYDz
	 2HnXNF2spO3gL5mopPnFxMWtVo00D8F6CnU1GY3xNlTsTmwbAS67TZM9hUa5c1I7B9DOl
	 jppFgarsokr/DOGeLvjPCfA5JdBl6ILR5gzosqbXHdMoQ/R++vePOKK0D7vGSBvzUeAiN
	 ImguJ6PC/rx7L9YK96cZ0OHZIZ1WAzbUFt6aOcAsLNd87kYK54uY0DWyOtPSRWXtymA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519716;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Ga2CtHhmpp493fMmTKiLLjj4QXoekkVc3ojuaTj3dvQ=;
	b=m/oWYFFM+RlOgu3vEW8vv8zdWTaMaOqCM2pqygygcH4WrLqc6z6L3qMk2bHRcca9QdQ3
	 v0UBln971P78N1GUrdugFuDLLQg/xbmuANzxXSNP2wO++VD1Qao4Af6YotKIJlAlO8NB4
	 lPyVOsA6xVyFtykkAfWvP3STJRvsElFsG9iMAJqtmuEh0fcSOglYPYu0Xft2Xl4cXlKcX
	 5Pl9lUlXynv3o2/8rppat3fuBz3eAoLD44l94LmY6D/qERgShDbi65Ih2uvdeNamGy/Yz
	 hVW++EU0pmP+HeW4Jvcev3QmlFyH/citIEQ4RWcY32KOCs9q7/oQO25wyD7Dw7NukRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TmLXHWt/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E68606A31F
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 01:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmLXHWt/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31651F0092B;
	Sun,  6 Dec 2026 01:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519716;
	bh=Ga2CtHhmpp493fMmTKiLLjj4QXoekkVc3ojuaTj3dvQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=TmLXHWt/MnwDrPS/S5/uGrudf68E501eWd8llI8j+CNTKkTyCpS6E5RcrLPciZy8/
	 0LIjjCj+uqUKtV1NvySoowkV98/2bGUJEr2XyTdwuwMogI/G5sRWCUcCSd7+WR0dYc
	 7hXUXaUvmSctpjQk1h310hvANQ5ijxFiUI8jEvNKE4bvJq+gLBWWcz5x7M1R5Z0UjP
	 OUtkkD3/xDY+wTk8IOOg6pcD8ZQXYvcvUTRWfHMVo/80YFkrgt7gTc8pYyVKETDfNg
	 KDk38cq+wNn03mlfJpPEUw5+EXCqvOowsgizg57KGNVf6Bh99vNOtCJgZupGRyt1JL
	 dXaRUqBndsKHg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 30240F40066;
	Sat,  5 Dec 2026 20:15:15 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 05 Dec 2026 20:15:15 -0500
X-ME-Sender: <xms:I7cUaxRoUdRsjyG7cls7RozRNu1Ze_ztfMQ8CQ4QMzKsaalN_wa5hg>
    <xme:I7cUa1kcKrAiSb89ClPxkQZOsZillP0A2F55FpaqOzddkOle_I_SQ8-lRiQcgBPQv
    ZweltbTGIk3FwRWGko4p0R4jR3xgZQzweBMxT_jhT37oqltQpWHbwyg>
X-ME-Proxy-Cause: dmFkZTEZVerWRx1IXK5m0acYnDX2QLwZfr20EacOthsMedheLaDaBElHHRrrgTOOnwV14t
    cheeLYFgqa2w5Oz470eQ6wBQaDvnagE9XEQIlao7AgwN51/3E5CbozdYYUZ+kxyJPnDg5z
    6YnggChY0nqQ4gw0gRdj8FwYJvrsaHLoe0pyM6eBpH8ZgjNIFx5gAOWTliApn0PzPDGyJK
    2TG3Trqr2rZZyOgTPESdbfwkHXfbpeqA9cqM/eseiBXKpTaSzasru/xdKX6ryoOHas9r5q
    oqg2K3+YrRO+1HycQh1G/oRLpLYRbZsRs4Vom0+BOD9poV7d/1wwVpSW9ZOIe6HROiiZfH
    KWdiA18CZq295kW08tQg8XiLqENSOJ/O3elz1QZLPy6JbUs/DAmCyP+CmO4X7GxBCwXWVI
    KA3Po+tr2sbqUP/inBvNB5m92KQqfckzJ0yBGKNML0hXfs7bX8y3Lav21yS9xgDo2NvuqQ
    XzvyDydv8RqgpZJj1ehxYfmW/LB/QQax7PqmtmGQOIxb1vGRKMrNeSfgOj/QXZ3xNR5MtG
    MKs9Obm6AFEF07QaomXDdOKixeRNkfS1vMw4UTMBaxQ5C6ybbCk5HRqZt9J/PQrmxMRQdy
    d3lgNpL5jCxPuPYbBfTFNGuo7yMEG9vbIbJ23tY1h/oLOhpA7E8/3KRT2vYw
X-ME-Proxy: <xmx:I7cUa36eO2kvv01wM0NuvfOeGSPCEiO547aaroDgb130f3nmNX7ziw>
    <xmx:I7cUa6u9D5i8OaptpQyF12kwi4w-6--NnW1M8cEV3rhkRf1PZAg6wg>
    <xmx:I7cUa46ZALREg7CpHRCr72bLiOv4X-0NVSvGMZA_XiudHVwIZ22RXA>
    <xmx:I7cUa1VDtS9SEnQjoUSyD6EhaPF8K3OOo_UkdhvI5qzDeWHKgCHC1Q>
    <xmx:I7cUa68c83rw_2MlWEleDyki68XvN_Xwl661bTrOSXHZNyUddijJYLwk>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 14553780075; Sat,  5 Dec 2026 20:15:15 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AkK9xiJcrb7R
Date: Sat, 05 Dec 2026 20:14:54 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Rida Shamasneh" <ridahani@gmail.com>
Cc: "Calum Mackay" <calum.mackay@cdmnet.org>,
 "Jeff Layton" <jlayton@kernel.org>, linux-nfs@vger.kernel.org
Message-Id: <26c6d72f-d5a3-43df-abda-8aa5a9ff5f4b@app.fastmail.com>
In-Reply-To: 
 <CANkg2rOxaRAr+mfH3hP79pj-0NrGDkbZEf7B=CaXc12qvi+7Ag@mail.gmail.com>
References: 
 <CANkg2rNRVyYLYLaVnCz75nYvC0DAKrphNazX1Asacf8MuBnxAg@mail.gmail.com>
 <525d6d4a-f015-415a-a4b9-9ffdbb8966be@app.fastmail.com>
 <e3e8abb9-caa1-432a-ad3f-335106fce817@app.fastmail.com>
 <CANkg2rMdsNvRnccvEQLAcMw6udvLOggpumNWXdL4MSRKwn4xTQ@mail.gmail.com>
 <CANkg2rO8NOJmUph8AGc81_HhY8p=awDm=9iNPbJ8f_AfuDsj1A@mail.gmail.com>
 <CANkg2rOxaRAr+mfH3hP79pj-0NrGDkbZEf7B=CaXc12qvi+7Ag@mail.gmail.com>
Subject: Re: RFC: RPC-over-RDMA client transport for pynfs (testserver.py --rdma)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sat, Dec 5, 2026, at 5:43 PM, Rida Shamasneh wrote:
> Hi Chuck,
>
> A short update on the RDMA work for pynfs:
>
> You can get a quick overview from the following PR:
> https://github.com/RidaShamasneh/pynfs/pull/1
>
> WHERE IT STANDS
> I plan to share it as a series of 6 patches:
>  1. rpc: add an RPC-over-RDMA client transport
>     (rpc/rdma.py and rpc/rdma_verbs.py)
>  2. rpc: pass transport hints through send_call and add connect_rdma
>  3. nfs4.1: add --rdma to testserver.py to run the tests over RDMA
>  4. nfs4.1: add unit tests of the RDMA transport
>  5. nfs4.1: add server tests for NFS over RDMA
>  6. nfs4.1: document running the tests over RDMA
>
> Over TCP nothing changes. RDMA is only used with --rdma, and the
> librdmacm and libibverbs libraries are loaded through ctypes when the
> first RDMA connection is made, so there is no new Python dependency.
>
> TESTING
> Against Linux nfsd 5.15 over soft-RoCE and soft-iWARP, and also against
> NFS-GaneshaV15.13 (source with RDMA support) the testserver.py --rdma
> run with --minorversion=1 or --minorversion=2
>
> LIMITATIONS
> Client side only, NFSv4.1/4.2 only, no reconnect, and tested only
> against nfsd over soft-RoCE/iWARP (No real hardware or RPCSEC_GSS).
> Some behaviour is nfsd-specific and described in nfs4.1/README.
> I also have a branch that adds --rdma to the NFSv4.0 tests; I would
> send that after this series.
>
> When do you think I should submit this patch series?

I expect a fresh pynfs release might appear the first half of January.
When you see the new release, we can start working on merging this.


-- 
Chuck Lever
