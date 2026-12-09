Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844890;
	b=EzztU050dC5WaGM0x+0Z4+m7rDUebaAW5byVJ7TZ+sCSEpHpFhE+LcbYmFLwuJbOQ2Co
	 NnCQV2iFTZ59oefG86DyqOHVkk7UdjtrustRAJ6JmE2rKsQpEYu0GisTYWzroNOyFNcXf
	 y6k6s1KNPPk9sJwP57egOfF6lDYJ0guUxxSY8eDUKqEoLGYSDwBnGbh9UNnZjW/tntCDL
	 qn0yJH5uNi3heQfrlB8N4EDNTiySI7qFC2dCLAbOMP0+QaZ6G9wRxNadN3EFWZPX1stgz
	 awKJZk4yKlvkiN0A3JtZnZ/V7gaCtgwJuUkUqO0ItkNuavepyjcPlWZf6VBpu+KJcOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844890;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=oW/GqNIPtmDLSZ6V/s+JBnCGKWQ9QxeVUyTrioHWonU=;
	b=Pb1n14es6hQZnNLBnKsaZLlHdJ3v9fbFVkHeNzyXI4kHDW18+jG2GwNq/SVY6+fUs+FF
	 f42cFSd0Qo3VOtIIrzK76nIkt9/KlpSuTUaLqqM8l5emASLiQmJn1xLcPekEbICJblZby
	 Xf92J+0+MQ4zzpvP6L7fpsl5XeWDksur78JIUxo9/EU8iJ4nCmf9DReYrnJ1hNN/Klre7
	 WreekUjarBmWapfhi5kSGyI5R2Fs6EYxTk7QM0j/qD1iUKX2qkkCXcIYCBIGmzK9id7+z
	 8aQfgD2sizlqPS+LV2zOGrkJPxATUT+BxNQOKhwKLMbK+rG+uAWnuJc5+6KYOmslAHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWUYTW2k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F33606A6A0
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 19:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWUYTW2k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6711C1F00936;
	Wed,  9 Dec 2026 19:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844889;
	bh=oW/GqNIPtmDLSZ6V/s+JBnCGKWQ9QxeVUyTrioHWonU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=bWUYTW2kEWYtTbtcN6ynsFIhGxA8p9p4bbGqrLCBY4iJxXl0ZujqSiXqN388UrD/o
	 JQmHT0KApodbsSRB+SG3mj7cTPT/3OVyQcyzOa5zD1bxv8jPYpeR1mCLdnm6lu0LwC
	 4aN68x9IxZCmlo38J4u7vIQs437q1Y4JhtZXhWDnmvBWhjCO72VKaw/DBDvwtCbZY4
	 UgnP7InGClM25mUAGccac3jJhSYQD6ouw17aTfKLXDkPeh3mXtP5uUujdsDsckjIBI
	 dmwwKY6b7nST8JeTEOpFkx1y542vLVsJ/VPKqgkFkm1TgwAeWj4iNDBAaetI976XIS
	 3zjAcQWi3jX/w==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id A3E07F40067;
	Wed,  9 Dec 2026 14:34:48 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 14:34:48 -0500
X-ME-Sender: <xms:WK0Za3Zc3nHevTA890mUqkFked6p8_y3sY_QkHDkX8CdC3wqJspSCA>
    <xme:WK0ZaxM2Fq92qNADsc3c0SVmfMGjEbd3-edPVTeXpF8SS9QQN1l4KAQoy4JvO_41D
    WooaAp06SiHdvmYsXa9M1HnKeFm3FyhRrw-EE75IZK_owQqt3JvoWJ->
X-ME-Proxy-Cause: dmFkZTENpyIQ7r8mtOwltkzpdHPb/+RQBfFIQDT0Wig1AU4qOgJY7XCbgBtOwq0HvOISyZ
    n4yKIq0X/zSGQ/mnC5Lu0HpTH7jasnKLz9x+rAwrxSSC4QwK4YibPgLLmWhG/ZJEKMGpf0
    vnrg3RM43D9Z2CH5Bh0vnSTAW0+CjLuWmZwieVfsOSV1yrGzIbQOeQ+LeKa0iVqZTjz8Wr
    7EBho3dOwbm5FT7tlpUvNnKoJpfnyTnqmJ/ZtZvcSYGJuEEB8LZVhdkERoj1rPyKnyGniG
    gNO82Wri228jpO9ccRvPhKoyEcXc46s9ZNjMcyP1PpdiWZYEC7POv4rfwhqm5dJwUsWpeR
    7cil9/kGZKX0UxpCHeheqLnmCJSxcCZVCw024VlKWHapMwQJYS6co7e8WVh9SSetzZzPqu
    CkW/wiGcBpHCKSoYclsG78hX9UvZR8vbQQanv39sbVtL8BWVvmrYUoaAaRnxScXde3a0en
    xzLuHIqlzLxmbTzZL6YFUbE928nudowyjdvFzrs297ftEt4tpgDm242yWSuJt89QtE/Wu+
    9JbG4QNW+zk4vnq2ft/N8PSJublbBSQlCj83Xlf72bm3rbQtvrklSyhkxWsnE8HTg1kren
    BjzzP8SgjHG7yR4DYtdWs/i3t4Eh0FACsyKKGdH016IE8TzXrddvqKsZb0Mw
X-ME-Proxy: <xmx:WK0Zay7mRNXOq1DUVnp12LgGEp1VZf2520wbg0WuXLkcsL2RvciH6Q>
    <xmx:WK0Za-9WAPzHSrSpdVZO6qx2HF-xq49FeOiuY52NZ_Qy31wRiCFaEQ>
    <xmx:WK0Za8GVsVxq6Upzn-vUuXF0pjsfLe1vft7nVJkbdxVK3AjnKUn8Lw>
    <xmx:WK0Za7WgFkmazpKQj7MyT9Ep1HjHQjflUXR-RZYTPT2x5N9i30VraA>
    <xmx:WK0Zaw90oSM9r34lyf4rwG2okQ2GQaVO0aG4XF2x_kKIDNbVYHe9rGk8>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 76758780075; Wed,  9 Dec 2026 14:34:48 -0500 (EST)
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
X-ThreadId: A-ku-0UOGl4J
Date: Wed, 09 Dec 2026 14:34:28 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>,
 "Mike Snitzer" <snitzer@kernel.org>, linux-nfs@vger.kernel.org,
 "Trond Myklebust" <trond.myklebust@hammerspace.com>
Message-Id: <40b9b799-31c0-4580-9ccd-b3ef524a4687@slotpi15m67>
In-Reply-To: <20261207-localio-deleg-v2-1-32ecf3eeeff1@kernel.org>
References: <20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org>
 <20261207-localio-deleg-v2-1-32ecf3eeeff1@kernel.org>
Subject: Re: [PATCH v2 1/3] NFSD: don't recall a LOCALIO client's own delegations
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

[ dropped stale email addresses for Anna and Dros ]

From Jeff Layton <jlayton@kernel.org>:
> An nfsd thread can do LOCALIO opens too, when it re-exports an NFS mount
> of a local server and reads from or flushes it. Such an open isn't for
> the client of the request being served, so nfsd records it in the
> thread's nfsd_thread_local_info instead, even with a client ID of 0, and
> nfsd_breaker_owns_lease() checks that before the svc_rqst.
>
> The client itself isn't looked up or pinned. nfsd shutdown destroys
> clients and frees the client tables without waiting for LOCALIO opens
> in progress, and the delegation being broken pins its client anyway.
>
> The client ID can't be inferred from the LOCALIO handshake: the I/O may
> come from an NFSv3 nfs_client, as with flexfiles data servers, while the
> delegation belongs to the NFSv4 client of the metadata server. Nothing
> passes a client ID yet.
>
> Fixes: fa4983862e50 ("nfsd: add LOCALIO support")

With only this patch applied, the only caller still passes 0, so a
LOCALIO client still recalls its own delegation. Could the subject
describe only what this patch adds, for example:

  NFSD: let a LOCALIO open name the client whose delegations it spares

Patch 2/3 carries the same Fixes: tag and does not build without this
patch. Should the Fixes: tag move to 2/3, or the body here state that
2/3 is needed to stop the recall?


> diff --git a/fs/nfsd/netns.h b/fs/nfsd/netns.h
> index 16be473f2c04..f09d88085494 100644
> --- a/fs/nfsd/netns.h
> +++ b/fs/nfsd/netns.h

> @@ -281,6 +285,16 @@ struct nfsd_net {
>  	siphash_key_t		*fh_key;
>
>  	struct nfsd_net_cb	*nfsd_cb;
> +
> +#if IS_ENABLED(CONFIG_NFS_LOCALIO)
> +	/*
> +	 * LOCALIO opens in progress outside nfsd threads, hashed by task:
> +	 * struct nfsd_localio_breaker. Written on each LOCALIO nfsd_file
> +	 * cache miss, so kept off the cachelines of the fields above.
> +	 */

sashiko's review of this patch is here:

  https://sashiko.dev/#/patchset/20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org?part=1

Claude traced three of its findings through the tree, and all three hold
up. In order of importance:

 - A nested open with a client ID of 0, started by direct reclaim inside
   nfsd_file_acquire_local(), inherits the outer open's record in
   nn->localio_breakers. nfsd4_localio_breaker_is() then spares the
   outer client's delegation on the inner file. The nested open is the
   one I most want v3 to fix. Either a shadowing record for a zero ID or
   a memalloc_nofs_save() scope around nfsd_file_acquire_local() would
   do.

 - LOCALIO writes under a spared WRITE_ATTRS_DELEG delegation never set
   dl_written. A normal DELEGRETURN carries the NFS client's delegated
   mtime, so the exposure is revocation, and a DELEGRETURN that the NFS
   client retries without attributes. In both cases
   nfsd4_finalize_deleg_timestamps() returns early and leaves the
   timestamps stale.

 - The unlocked hlist_bl_unhashed() in nfsd4_localio_breaker_end() races
   with bucket updates under KCSAN. Testing b->net instead avoids the
   read.

The bucket lock taken under flc_lock concerns me less. That one would
need a measurement before it is worth changing.

Can you send a v3?


-- 
Chuck Lever
