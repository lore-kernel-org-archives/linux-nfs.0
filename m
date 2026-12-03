Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328271;
	b=vkzolq3eQx0KPd5oNo3nGDOcma28JJ68bwdW6IDiCH4wkdPy2bT+28JtrvAswljVucU+
	 j/gwg1BE0zmIm2YaoIdgxeua5jv979AxTYDsnHNmxfj363PfRZOsQ2WJhOabw3qR+F5B/
	 Gvg8W434rjPIOu8sW16eZceQo+5kf1f5RrFFXb5X4+x6+MQ6dISzizWDqJrpmrjkG9G60
	 ZZaOPhid1fb0muqQiRdJ2wuJgh712H2zg8kG9E/XHCdTHJ0hp5ZkB/w8aq6VbfNCxJEB6
	 mtq2fQeEnlrzpuwTAdzjkDGaMbLWfH7EWpI6dIEehZHEk1T7ySSkrqcuL/Nh4MAkYuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GfgmDt7pvGLQtrnTk+D/O2OkdYvCBRfX0iU6LOKC8do=;
	b=UefPRHMaFCJBa9N4c6lyVJRp3npMvgtHsRU7Hmtruo/STCO0ZSXSqDVcrYRzN6NHJCnU
	 TttobroIgYlLWAaWcQ1dtIFRNl27wcYlGEJEevN0axEX0WD0EMsHYMxS0pSjVYlMDgs8s
	 sVFuRE9y1gM+tYLgge0VqGPWhmufw5tLrNijYkRMyJuX/IqTmmpkBL6iMz9eBRlKv+AEY
	 +297wvY1+qd4TRvWPnDic5LqR2mIRbW+8gtgw/6IgHmki2WKERQ7XI5w8UwErAzZppqmv
	 cXHoLiqD9M1wf31A1SRzN/ppPEJ7U0n82m6VVBfCifkr2llwogsg4VkH3gcn2KI9SSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOTIEY4p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA1D606A322;
	Thu,  3 Dec 2026 20:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOTIEY4p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241D91F000CE;
	Thu,  3 Dec 2026 20:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328271;
	bh=GfgmDt7pvGLQtrnTk+D/O2OkdYvCBRfX0iU6LOKC8do=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DOTIEY4p0AEA13hn3v4iSPeUd5wiIoO/2aWzx21MRJTsH+KRiaZXDpd/CgN18Lb+s
	 +wCG38IRzRk/QYfzjeqx41Q9ar7sJ8TKSGQBtZQVmikxUWqN1UHmvoHqpV5SKJ+S7r
	 BQGDp1hZre9gKSyxTn7aQBeWIjksv2l1vzvlMKPJMWl8tJi3aalZWO2sX9TLYFTBh5
	 eInfJExRcpxapbBVQJ2bVMWBhwEjUaA3pXEBpNvF2RunEbwHlic6WVaWzNQHKjQHAM
	 nt2EZ7C7UaObHIWEBHcSI15pqtOTZBGAlUa3TU+Xkokb8mk6JBnPk26oGL2kAcCkyU
	 Ha491y0r/Ye7g==
From: Chuck Lever <cel@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Ziheng Wei <zihengw03@163.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] lockd: serialize server host->h_rpcclnt across rebind, async submit, and shutdown
Date: Thu,  3 Dec 2026 15:04:27 -0500
Message-ID: <179632824227.942486.637579046259833589.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203033323.1669162-1-zihengw03@163.com>
References: <20261203033323.1669162-1-zihengw03@163.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 03 Dec 2026 11:33:23 +0800, Ziheng Wei wrote:
> lockd_down() -> lockd_down_net() calls nlm_shutdown_hosts_net(net) while
> the lockd kthread is still running. nlm_shutdown_hosts_net() shuts down
> and clears host->h_rpcclnt without holding host->h_mutex, racing with
> server-side callers in the lockd kthread:
> - nlmsvc_grant_blocked() calls nlm_rebind_host() without h_mutex,
>   passing a freed or cleared h_rpcclnt to rpc_force_rebind().
> - __nlm_async_call() drops h_mutex inside nlm_bind_host() before reading
>   clnt->cl_procinfo and calling rpc_run_task(), so a concurrent shutdown
>   can free clnt under it.
> Also, after the walk, a server host in that net can still bind a new
> h_rpcclnt that no later step shuts down.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] lockd: serialize server host->h_rpcclnt across rebind, async submit, and shutdown
      commit: 6b5d3d40493cc1af87c35a9ef6860988320481fa

--
Chuck Lever

