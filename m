Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094051;
	b=I95esB5goWJqtnNqMBwWwbO+3MyvTeEFsjRnvmKlijD1R85gUoBXMtOl0VsfJng++HH3
	 SXPiF0DztaH9mYavX6HHZggHLGhY+7qdy8kGVYX70PcyS9Yzf0jH/FxJVgzcm2NJAY1pY
	 +FgMUCuIYBnFgmpsnTaJ/LSiC1jiRQ7+0MNNTCsyqrTTl3DLnLw5oI3FqxmL42bM4Z2Ya
	 kJk6132BHMN6y1WjsJvBQ/XbbGbukUVwPJVFn8xnd4coyMgBVaef6S0cuERvZool7UgIN
	 ANpw8P548RvwyZqoCjTvI4E68IuSsrJ8nTu4PxggkHB+tjrN0PcZqFHSg5JgflFMlmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094051;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=x3rdJRKAk+bwzBJEyLI2vtBd9npDGXpZqjPuS8/aA/8=;
	b=EaMqNtexR1jGzbOv5SHCiikZAlFeFo/90VZpSjChgyepi6nzXtSfDvTqqjEXYaw8UtN4
	 aomOd0mWygHug1maMeA9jKTJn9H95Cki7Lz6pPmguM3jFY/95M0GeRRxYA0fPoey7/UZS
	 Y2Q6/eLvii5d/WAU0l83dZRlTsVRRwiQXNsq9a6BEWuBjJduyKPX6GIkkrmaAJnbcvfcl
	 tbgMA/AoXOYchjMoz/d59XP5t6wz/QgMhWkh5kou8lMxjiNuXuUN5k/vzcVZPutzotkqZ
	 z8yJIWr4DDQpb3c59dJoZoXj7ry3diMQ+KagIOUrNxKDa3aR2Qitg9Za4vzjHidiMzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AyQeSG5c;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C498606A31A;
	Tue,  1 Dec 2026 03:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C498606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AyQeSG5c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=x3
	rdJRKAk+bwzBJEyLI2vtBd9npDGXpZqjPuS8/aA/8=; b=AyQeSG5cT1lhAn6SqM
	ZdiZ7hUFN5FsCQIFP1LcWsoxsmXV32uocefqvNQBh3GgV/CneWpkmUiFph6mtwXJ
	drDWtaqKjVtbiHg0jIsyIf/gyvsuzmpa3ADVNvdpOxDn+x1Y6Np6gHyC2wVoVt0f
	Y+tKLGAlUAo0gRJ6vuAPDVPA4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDnU5c3OA5r4AjYJA--.55474S2;
	Tue, 01 Dec 2026 11:00:08 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Chuck Lever <cel@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] lockd: serialize server host->h_rpcclnt across rebind, async submit, and shutdown
Date: Tue,  1 Dec 2026 11:00:06 +0800
Message-ID: <20261201030006.1523455-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <570eea50-ec04-4c3d-a834-0a052981b02e@slotpi15m67>
References: <570eea50-ec04-4c3d-a834-0a052981b02e@slotpi15m67>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgDnU5c3OA5r4AjYJA--.55474S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ar15GrW5urW8CF4kJF4fKrg_yoW7GF45pF
	Z2vF15Kr1vqrW2vFnFkF47XFyF9rn8AFW5Gr95Gw15uws8Grnavr4v9ayj9FWUCrsaq3yj
	9a1UX3Z5CryDAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j10PfUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hh6ymsOODg+AAAA3d

On Mon, Nov 30, 2026, Chuck Lever wrote:
> nlm_shutdown_hosts_net() drops nlm_host_mutex before
> svc_xprt_destroy_all() runs. A request that arrives on a still-open
> transport in that window reaches nlmsvc_lookup_host(), which can
> allocate a new host here with h_shutdown false. That host can then
> create an h_rpcclnt and queue async replies after the shutdown walk has
> finished. No later step in lockd_down_net() shuts that rpc_clnt down.
>
> The window predates this patch. Still, the commit message promises that
> rpc_shutdown_client() drains every submitted task, and that promise
> holds only for hosts that exist when the walk runs.

You're right. The v2 commit message claimed more than the code did.

> Might a flag in struct lockd_net work better than a per-host flag?
> nlm_shutdown_hosts_net() could set it before the walk, and
> nlm_bind_host_locked() could check it under h_mutex. Hosts created
> after the walk would then be covered too, and lockd_up_net() would
> clear one flag instead of walking nlm_server_hosts. Alternatively,
> could lockd_down_net() call svc_xprt_destroy_all() before
> nlm_shutdown_hosts_net()?

v3 uses a per-net flag, ln->nlmsvc_shutdown. nlm_shutdown_hosts_net()
sets it under nlm_host_mutex before the walk, and nlm_bind_host_locked()
checks it under h_mutex for server hosts. v3 also has
nlmsvc_lookup_host() return NULL while the flag is set. After the walk,
a request can then neither find nor create a host in that net through
nlmsvc_lookup_host(), and that path no longer calls nlm_get_host() on a
walked host.

I also looked at the reordering. By itself it does not close the race:

- svc_xprt_destroy_all() does not wait for a request that the lockd
  thread has already dequeued. svc_udp_recvfrom() and svc_tcp_recvfrom()
  call svc_xprt_received() before the request is processed. The
  transport can therefore be closed and deleted while that request is
  still on its way to nlmsvc_lookup_host() or nlm_async_reply().

- nlmsvc_retry_blocked() does not depend on the transports. Suppose it
  is in nlmsvc_grant_blocked(), holding file->f_mutex, when the walk
  clears h_rpcclnt. __nlm_async_call() would then create a new rpc_clnt
  before nlmsvc_free_host_resources() can take f_mutex and remove the
  block.

The bind check covers both cases, so v3 leaves the order in
lockd_down_net() as it is.

One case v3 does not change: work already running in the lockd thread
can hold a host reference while the GC pass runs, for example between
nlm_alloc_call() and nlm_async_reply() in nlmsvc_callback(). The GC pass
skips that host. It stays in nlm_server_hosts until lockd is started
again in that net and a later GC collects it, or until lockd() exits and
calls nlm_shutdown_hosts(). If the netns exits first, lockd_exit_net()
warns about the leftover nsm_handle. The short reference that
__nlm_async_call() now holds across rpc_run_task() is the same kind of
reference. This predates the patch. With the flag set, such a host can
no longer bind an rpc_clnt.

> The only caller, lockd_up_net(), always passes a non-NULL net. Maybe
> the "net &&" test isn't needed here?

v3 removes nlm_reopen_hosts_net(). lockd_up_net() now just clears
ln->nlmsvc_shutdown before make_socks().

> Nit: the neighboring fields carry a short comment and h_shutdown does
> not. A few lines further down, the h_mutex comment still reads "mutex
> for pmap binding". After this patch, h_mutex also protects h_rpcclnt
> and h_shutdown for server hosts. Could h_shutdown get a comment, and
> could the h_mutex comment be updated to match? If h_shutdown stays in
> struct nlm_host, could it also sit next to h_mutex, which protects it?

h_shutdown is gone. nlmsvc_shutdown in struct lockd_net has a comment,
and the h_mutex comment now reads "RPC binding, server h_rpcclnt".

> nlm_shutdown_hosts_net() does much more than undo
> nlm_reopen_hosts_net(). It expires every server host in the net, frees
> their lock resources, runs a GC pass, and calls nlm_complain_hosts(),
> which logs "couldn't shutdown host module" if any host is still
> referenced. Is that full teardown wanted on a make_socks() failure?
>
> With a flag in struct lockd_net, this error path would only need to
> set the flag again.

No, this fix doesn't need it. In v3 the err_socks path only sets
ln->nlmsvc_shutdown again. The full teardown would have collected, for
example, hosts created by requests on a listener that make_socks()
opened before it failed. That window predates this patch. Also, if this
was the last lockd user, lockd_up() calls lockd_put(), and lockd() then
runs nlm_shutdown_hosts() as it exits.

Separately, Sashiko's review of v2 pointed out that the nlm_get_host()
I added in __nlm_async_call() resets h_expires. If that races with the
walk, nlm_gc_hosts() skips the host, and the host and its nsm_handle
outlive the netns. v3 pins the host with refcount_inc() instead.

I'll post v3 shortly.

Thanks,
Ziheng

