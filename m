Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268683;
	b=XIpFDs9VmApmgAFMUIiQlRBA9fT/4QEX+jNVf4BIRhL4xnaLYb54AkfHGjEQdRdmqyfP
	 I1ydDGPApyr9pFtcf4mwaS99QZvM/Qf7CUwQh3kzbV8cDmFfB6TdcFFZ8avsTWjxsrV50
	 Usc16naMIjHwx7V9omZ6j5jt7ggl0KCVe2DDbfIEheGdVYLNRMb2r17ceQhn4yy4vw6Q9
	 Ju65t4QfoYsjKPpqOXDUEu9dHDne3/yiB3k8FnS3+HndfiRaREESkyhAfGhybJFB4Uxqu
	 yLB5a3XhC8biURru1g88KpoJOUYTRb27zbBQoNzBec+7n2kdjbG+QrK+HDTONYJCrww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268683;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0JglDHvtM9jHRmerv3rD7cchCYT4wjUYwiu/PSklthI=;
	b=zmopvJXmW1ikOqa0PsNzcpWy1RloyQXUFInTpWitVTB0T9xiCyPndUCiEmHghj60r1Tb
	 yG7lCGZX0B4NqvS8XKxHpJrTI95rOMvIAf8KiuxkKlyVjteQ9StVWxa9cDNiyAQL2szga
	 3sixx+PIvHqrZ0KV7mQoU4YAJmTFYhr6G5H05xiEE//Y2+PC/lv+fVPC8FdoQK3T32eve
	 05626cvgWizazWWb8z8KFabKNxJR/MNf6t0CVsczu3UItacLdkm4MKWTRtq1GtUrcunk0
	 +4XzuOw7GOk1hSBQbh0pHY6vPxrXk6RVe1Voc0m0MwoQROnUxunaxrpZZFIEcZNGCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UoN0YpCR;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995BD606A32C;
	Thu,  3 Dec 2026 03:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 995BD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UoN0YpCR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0J
	glDHvtM9jHRmerv3rD7cchCYT4wjUYwiu/PSklthI=; b=UoN0YpCR5+NsxeQOkn
	/PTzMZNKJMsqIZcuOdGBGeebJBtvC/jWOoSS1jhcJljrZiQUz99O0E41pnujuk7m
	1tlBuAgZOLukCxCwXCMDm3npGNxmto7kZmluF/5rLMKJfi6vMTyfSJnbkQTo8xlR
	oY8jVCsD6Y7R+g1aOdJNCwGvw=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgA3mpVn4hBr2jJ7Jg--.42308S2;
	Thu, 03 Dec 2026 11:30:48 +0800 (CST)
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] lockd: serialize server host->h_rpcclnt across rebind, async submit, and shutdown
Date: Thu,  3 Dec 2026 11:30:45 +0800
Message-ID: <20261203033045.1669017-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <25a33878-e383-4117-8c74-75218ab57e67@slotpi15m67>
References: <20261201030024.1523501-1-zihengw03@163.com> <25a33878-e383-4117-8c74-75218ab57e67@slotpi15m67>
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
X-CM-TRANSID:PygvCgA3mpVn4hBr2jJ7Jg--.42308S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFy3Kw4UuryDXryDGF4fAFb_yoW8KFy7pr
	Zag3y3Kr1DAr1xZ3W7GF48ua4Y9wnxJFWUJ3WkW3sxZFs8Gr1Sqr1q93Wa93WUZF4xK3Z0
	gF4jg3WYk3WUA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j1PfQUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QixAmsQ4mhaMAAA3N

On Wed, Dec 02, 2026, Chuck Lever wrote:
> Nit: the kernel-doc comment above nlmsvc_lookup_host() still describes it
> as returning a matching host or creating a new one. Could that comment
> mention the NULL returns? Something like:
>
>  * Returns NULL if lockd is shutting down in this network namespace,
>  * or if a new nlm_host cannot be allocated.

Added in v4.

> After the split, the "Create the NLM RPC client" comment sits on
> nlm_bind_host_locked(), and the nlm_bind_host() wrapper has no comment at
> all. Neither one records that the caller holds h_mutex across a bind that
> can sleep in rpc_create(), or that a server host gets NULL once
> nlm_shutdown_hosts_net() has started on its net. Can both functions get a
> comment that covers the h_mutex requirement and the new NULL return?

Added kernel-doc comments on both nlm_bind_host_locked() and
nlm_bind_host() in v4 covering the h_mutex requirement, sleeping in
rpc_create(), and the NULL return once nlm_shutdown_hosts_net() has
started (or when rpc_create() fails).

> nlm_rebind_host() picks up a similar unstated rule. For a server host it
> now runs only under h_mutex, while the client-side callers still call it
> without the lock. Would a Context: line in its kernel-doc, or a
> lockdep_assert_held() conditioned on host->h_server, capture the rule?

Added both in v4: a Context: line in nlm_rebind_host()'s kernel-doc and
`if (host->h_server) lockdep_assert_held(&host->h_mutex);`.

> Is this rebind still needed? The callback label leads to
>
>   nlm_async_call()
>     -> __nlm_async_call()
>       -> nlm_bind_host_locked()
>
> and nlm_bind_host_locked() calls nlm_rebind_host() under the same h_mutex
> whenever h_rpcclnt is set. h_nextrebind turns whichever call runs second
> into a no-op. Dropping the explicit call and its lock and unlock would
> leave nlm_bind_host_locked() as the one place a server host rebinds. The
> "possibly refreshing the RPC binding" comment could then point at the
> bind path instead.

Agreed. Since block->b_call->a_host is block->b_host, the callback path
always reaches nlm_bind_host_locked() under h_mutex and rebinds there
when h_rpcclnt is already set. v4 drops the explicit nlm_rebind_host()
call in nlmsvc_grant_blocked() and updates the comment to point to
nlm_bind_host_locked().

I'll post v4 shortly.

Thanks,
Ziheng

