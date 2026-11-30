Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062482;
	b=SNYHk+/cQ7FX0+F9BWdIjgUraYmHBgAcyOrbXeaF/+yG/7yOhkG1EXVhjT7cBYa0cHM7
	 Z36Iq7n+occNVype/9hJaORRE+yHiXsu7kZ4omHbFmBwPdOHfTsKiudU7jCvHBdAHsXgu
	 USMYN6HYpLRsvN+0SDd5MeHCPMRj2/q3Hal9MtydclGePX06dHEaGuM6lHYDalXN0PgrX
	 8FR2oZyL2s0keNPFP01SjFxuxFvSuPRBcme9O1wv4uK1mtsmOaL51Nm5f/wicRuuWXl8Y
	 GpOj5dYN+iR0tjxSkZtgVZ9g04DoIOSB+CeYN+giPOswQFnt4vAIVba0pKfiHNFdmAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062482;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=NG8TvweEkvOSdDgczIy4cIeH7ODN5gu+8bOfbEQpkX0=;
	b=svtNI0CTNK8EmaXTxKGojyKqtjRvGn43D+f/V6nTD5TMUwq1VPzdfb81Yzr6NvjJyjPq
	 NPve82qN3TvoIh3bGP0DzVzsibEV3cFDWs6cZMKzBoLkII7Mu+a3W+mggL4FHP/H4LXFh
	 AyZ+th33v63EoxSekLIAXVK7Hk0I1lvJZ6RlvjkBGY9x3D3OVE3EZPYQTOqoL8Az79qLE
	 jYfGsR8GylFhb2ZmTCvBx+x6+VADnyuKKY6CXlUwaPa4T147h8dlLuB137RrI8hYKvMMn
	 X6lHy5Xw6Mnac1FyM/D5xt0W8Z5Tfpjp+F8N1A+qQ/JgA2mrWRHC7RkpTEu7TP6uLfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUtxCC4Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB74606A31C;
	Mon, 30 Nov 2026 18:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUtxCC4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5138F1F00898;
	Mon, 30 Nov 2026 18:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796062481;
	bh=NG8TvweEkvOSdDgczIy4cIeH7ODN5gu+8bOfbEQpkX0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=dUtxCC4Z2kfMibNXjo7TSke8kbKqz/j+OCDn9C/qj117ig2kndpzJ9uTfPz9tsS0B
	 18fvfRgWQ+arfYx9w5pUhAzUmjCJSgf6awA3nyoQevKSsejPGJECpXM0/++ExPiQhB
	 q2iCiT12L5zl/aFEJy9SFAO5YPC40xqkm0G0JNzh+037ehqdYf1OpVCystTApmbdpt
	 tx7Oilb9ey92NDC3nGDMw0o+SBdsLlY0POXLkDasMSQDdSQqBImR2vecOrdwAzniCC
	 yCY25l2LR0MexsHcH+yCltvSA23LOCliy+rbi193UKGUJcvx4ASy6uUC0USvO2+bnK
	 2Pg9KZtkeREWw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 927A3F40066;
	Mon, 30 Nov 2026 13:14:40 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Mon, 30 Nov 2026 13:14:40 -0500
X-ME-Sender: <xms:EL0Naw3kHh_qeYfk-I3AS7gzavIP8CoWllH5udsuQaZqkuoXnE1kPQ>
    <xme:EL0Na16blV6mXl8J9kDyfLx8rby20ic3xCu6cWLyxiVvMF5KVFFypluACA1pGjFtm
    cyabm5JzQVVMT8Bnv2T-49OG3YbTk5PLmg1ONvkzbEnVrOFA0M3t1w>
X-ME-Proxy-Cause: dmFkZTGXIxoMfgfRscDx5zSXV4wVioFPHHUYJnr0SZX48ocK6Noi+Iw3WfN9bQXhtBe3Hd
    BUqZG57MeIwZFTTELfLWawMi3wQYmCHwM6Qs+xD8INJnpqeMDH+VZu5MiPbhlwp8X2FAuH
    YhxJnig49KJ/b/F7nEffJmIbrW1WhHDV7Ja5VBMph8G9+aYoAaZWhPFcsMMaAGDQDM1rBn
    4XEA2ehMnTTEputoLMJLMeuWyfUjw872XX+W9+8HTnumrwX7UTGFrEDhX30zCMfpt/YqDV
    90xecCIWqGbdflkdwc9nVpB0IIf5yLzTq1wNLB4UPd2Za1Gq4r8fvsuYUEXbAScJifRbiY
    N7oilZ8S9SHA274xpVXLyw56n1/eTrsA08B3YsfFcbzf7SV+BONcsZ7YXl3O8/JOq6YVk0
    URrDR01TUlzlyBWjv08UOxpEdyJ9RFImJjeT+w9UBpsBsQ2Lg6E/BaU5+wHQm/yZAsU0OI
    n0r8yKq84UmwxNoYMZZDAua3TYPSEadIeHsIHNQZESxoVLrWWRmPYRt1r0qcc+0OJzQrNg
    fHeyguAdNyTFKtKMljDS/U1pSTYe0iXJFHNKRwE3qLVChmMbBH38+WGHqXpV5JsEMLgbeB
    YQ7jckXFIVeUMtyZtXQ7z7sJUzlSwcc7VHbU7yfVDZMpJcv86UsyqRLy615A
X-ME-Proxy: <xmx:EL0Na_836ZkIeY0fPwQz2xJLiku_azC_jB5iCjuUaUwQMfrH57hULg>
    <xmx:EL0Na3hc4Y7lxuJbL9sPgH-eFWbfGrvcPOcjmd--K2mkenD2AYjDgQ>
    <xmx:EL0Na4Zo-WWkUzW-JbNFE5NiNjOVNWE5DFTWd6CdQAo1lVin1Smzjw>
    <xmx:EL0Na08iUEHd5y6O0_XpSQh-ZW-0iFSHF7J0s-_Fi3iFgtfAYv8C4A>
    <xmx:EL0NayMsUDfvvrUtNDIcF1edrvfMvgyfjXT8IIJIZA5f1hW1uRY3zukc>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 6D97C780070; Mon, 30 Nov 2026 13:14:40 -0500 (EST)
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
X-ThreadId: AhEMZep2xdyZ
Date: Mon, 30 Nov 2026 13:14:20 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Ziheng Wei" <zihengw03@163.com>
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Message-Id: <570eea50-ec04-4c3d-a834-0a052981b02e@slotpi15m67>
In-Reply-To: <20261130134320.1412254-1-zihengw03@163.com>
References: <20261130134320.1412254-1-zihengw03@163.com>
Subject: Re: [PATCH v2] lockd: serialize server host->h_rpcclnt across rebind, async
 submit, and shutdown
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

> lockd: serialize server host->h_rpcclnt across rebind, async submit, and shutdown
>
> lockd_down() -> lockd_down_net() calls nlm_shutdown_hosts_net(net) while
> the lockd kthread is still running. nlm_shutdown_hosts_net() shuts down
> and clears host->h_rpcclnt without holding host->h_mutex, racing with
> server-side callers:
> - nlmsvc_grant_blocked() calls nlm_rebind_host() without h_mutex, passing
>   a freed or cleared h_rpcclnt to rpc_force_rebind().
> - __nlm_async_call() drops h_mutex inside nlm_bind_host() before reading
>   clnt->cl_procinfo and calling rpc_run_task(), allowing a concurrent
>   shutdown to free clnt or allowing a new async task to be queued after
>   rpc_shutdown_client() has already drained cl_tasks.
>
> Add bool h_shutdown to struct nlm_host (initialized in nlm_alloc_host(),
> set under h_mutex in nlm_shutdown_hosts_net() while detaching h_rpcclnt
> before rpc_shutdown_client(), and cleared by nlm_reopen_hosts_net() in
> lockd_up_net() before opening new sockets so any surviving cached host
> can bind again after a service restart in the same netns). Factor out
> nlm_bind_host_locked() so __nlm_async_call() pins the server host and
> holds host->h_mutex across nlm_bind_host_locked() and the non-blocking
> async rpc_run_task() call, guaranteeing rpc_shutdown_client() sees and
> drains every submitted task. Also serialize nlm_rebind_host() in
> nlmsvc_grant_blocked() with h_mutex.
>
> Found by LLM-assisted static analysis; the original rebind/shutdown race
> was reproduced in QEMU+KASAN (slab-use-after-free in rpc_force_rebind())
> and v2 was compile-tested on x86_64.
>
> Fixes: 3b64739fb928 ("Lockd: shutdown NLM hosts in network namespace context")
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

> diff --git a/fs/lockd/host.c b/fs/lockd/host.c
> index d572cb27533f..06a3734ad2ac 100644
> --- a/fs/lockd/host.c
> +++ b/fs/lockd/host.c
> @@ -146,6 +146,7 @@ static struct nlm_host *nlm_alloc_host(struct nlm_lookup_host_info *ni,
>  	host->h_server     = ni->server;
>  	host->h_noresvport = ni->noresvport;
>  	host->h_inuse      = 0;
> +	host->h_shutdown   = false;

Can a server host created after nlm_shutdown_hosts_net() returns still
bind a new client? lockd_down_net() shuts down the hosts before it
closes the net's transports:

fs/lockd/svc.c:lockd_down_net() {
    ...
		if (--ln->nlmsvc_users == 0) {
			nlm_shutdown_hosts_net(net);
			cancel_delayed_work_sync(&ln->grace_period_end);
			locks_end_grace(&ln->lockd_manager);
			svc_xprt_destroy_all(serv, net, true);
		}
    ...
}

nlm_shutdown_hosts_net() drops nlm_host_mutex before
svc_xprt_destroy_all() runs. A request that arrives on a still-open
transport in that window reaches nlmsvc_lookup_host(), which can
allocate a new host here with h_shutdown false. That host can then
create an h_rpcclnt and queue async replies after the shutdown walk has
finished. No later step in lockd_down_net() shuts that rpc_clnt down.

The window predates this patch. Still, the commit message promises that
rpc_shutdown_client() drains every submitted task, and that promise
holds only for hosts that exist when the walk runs.

Might a flag in struct lockd_net work better than a per-host flag?
nlm_shutdown_hosts_net() could set it before the walk, and
nlm_bind_host_locked() could check it under h_mutex. Hosts created
after the walk would then be covered too, and lockd_up_net() would
clear one flag instead of walking nlm_server_hosts. Alternatively,
could lockd_down_net() call svc_xprt_destroy_all() before
nlm_shutdown_hosts_net()?


> @@ -638,6 +651,23 @@ static void nlm_complain_hosts(struct net *net)
>  	}
>  }
>
> +void
> +nlm_reopen_hosts_net(struct net *net)
> +{
> +	struct hlist_head *chain;
> +	struct nlm_host *host;
> +
> +	mutex_lock(&nlm_host_mutex);
> +	for_each_host(host, chain, nlm_server_hosts) {
> +		if (net && host->net != net)
> +			continue;

The only caller, lockd_up_net(), always passes a non-NULL net. Maybe
the "net &&" test isn't needed here?


> diff --git a/fs/lockd/lockd.h b/fs/lockd/lockd.h
> index 55958e490ee4..68d10d0aa48f 100644
> --- a/fs/lockd/lockd.h
> +++ b/fs/lockd/lockd.h
> @@ -93,6 +93,7 @@ struct nlm_host {
>  				h_server     : 1, /* server side, not client side */
>  				h_noresvport : 1,
>  				h_inuse      : 1;
> +	bool			h_shutdown;


Nit: the neighboring fields carry a short comment and h_shutdown does
not. A few lines further down, the h_mutex comment still reads "mutex
for pmap binding". After this patch, h_mutex also protects h_rpcclnt
and h_shutdown for server hosts. Could h_shutdown get a comment, and
could the h_mutex comment be updated to match? If h_shutdown stays in
struct nlm_host, could it also sit next to h_mutex, which protects it?


> diff --git a/fs/lockd/svc.c b/fs/lockd/svc.c
> index 8e1b1735acaf..c467b61de03b 100644
> --- a/fs/lockd/svc.c
> +++ b/fs/lockd/svc.c
> @@ -231,13 +231,17 @@ static int lockd_up_net(struct svc_serv *serv, struct net *net,
>  	if (error)
>  		goto err_bind;
>
> +	nlm_reopen_hosts_net(net);
> +
>  	error = make_socks(serv, net, cred);
>  	if (error < 0)
> -		goto err_bind;
> +		goto err_socks;
>  	set_grace_period(net);
>  	dprintk("%s: per-net data created; net=%x\n", __func__, net->ns.inum);
>  	return 0;
>
> +err_socks:
> +	nlm_shutdown_hosts_net(net);
>  err_bind:

nlm_shutdown_hosts_net() does much more than undo
nlm_reopen_hosts_net(). It expires every server host in the net, frees
their lock resources, runs a GC pass, and calls nlm_complain_hosts(),
which logs "couldn't shutdown host module" if any host is still
referenced. Is that full teardown wanted on a make_socks() failure?

With a flag in struct lockd_net, this error path would only need to
set the flag again.


--
Chuck Lever
