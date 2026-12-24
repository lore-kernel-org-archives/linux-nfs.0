Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126476;
	b=CNR5ulN/Dl3JPnm5QOBuObnuk75L2tGAouJOwjJmhFHGERN2bSkIOagT87brPeYsv77a
	 7T1+qT6CvSE0bHzxoOf/Tck8CDaDNGJ6637G3PrBw057VqHCEINXQetcCvFcYPLoaqn7I
	 Kv9y1QeO28+3dBDSdfnUjZSlwBWtTz4J+aDUhaulYOyIbb1/A8/JB6nOqPuRxeVwohyTP
	 6RSt2TYcr+hx6RulfSSLlyaeUERD/3unJGtkof7+zphasqI3qJ+b8TLOSBPqgALLUFB03
	 tozvAnHopRmxtdvoJaCFzUoU8HbVDlimVfA+hHiYm6pi0FC5xTLi6DqKJk1z6TRRQKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126476;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=UGxVd+riiUpQc188P2cKQgz9fmSiiVBSHPknHHhen/s=;
	b=yubCXmsliScz0XS1VdszP/chklzX3lLRJlO3artAx0Atq8mwhfX/ePOX4bdv5+RG/mWj
	 nqDttNC10q5z0BmdyPGZro2AiKz8AJUB7gZt3dQahRsIEvJQkklO9HUK0Gc4ebX+rZ3FM
	 vz8vAGAmDInhxU29Z1VvxiH/6wmbioUrzCXhq2zikpBAqYh1f7pLZ22VV+uhaB/Cjv8x6
	 zNSs0p4f/Y4joaCDtFgjYy0UTRFvkgV/eyhD5e6lFKtCo82qNlvmF/S2wDLI697Y+NYsW
	 z4kOft+0L9IW91YMZVy+FG3zjff9rC7sHZOI/zV6ZVkUjG3iUhOcDziIAkxLDxUnMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FObLnYEu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5352A606A31A;
	Thu, 24 Dec 2026 15:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FObLnYEu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A25F71F000DB;
	Thu, 24 Dec 2026 15:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798126476;
	bh=UGxVd+riiUpQc188P2cKQgz9fmSiiVBSHPknHHhen/s=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=FObLnYEupAtBqvcPJ043a3lIJorxrqeDppwHPhqmVNqdIzAWgcahSTtTOje5flH5W
	 h/Wq18iFCv5rFS4KY5dXADU4lLFRhrRDQDVPjb4aOb3SRn8rq8hwoHOGhyS4c7zTvC
	 OU/B18C8DQOhbaAImDUI4JZ2x5qRdheU6uSPAUkXQI6kSN7o443rjcnM7pVNRZYz/d
	 m2HVp36H7ssOqSv8CIra6UCiCfN5wiLwHTUk7ShtMgqLgrtnQOeYqDSQd3PqsKqegc
	 ugr4f6QsVb3m2SW6/vuOfJSQG9ojEDtKDlNMqAXaf9LkkGDKDVHDSy0p2ifYfAU4CN
	 4ABvymh2Pvnfg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id DBC1BF40068;
	Thu, 24 Dec 2026 10:34:34 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Thu, 24 Dec 2026 10:34:34 -0500
X-ME-Sender: <xms:ijsta9LgRYsBnK3tUt42eBi9l0mQyjbNe94JU7mV31bzJL8Iqo-wWA>
    <xme:ijstaz855E1Oo3KPDHZSEVoc9ihlUAqDaDdBlADubP-vXl4sAq3o2IB2pDaw8onMV
    4ydCqGO6wKAXqAY9qeL5-GjYmQ-EPxOSWO98bP5zolnN96OTd_G4tQ>
X-ME-Proxy-Cause: dmFkZTG1RFtEO/69ioECyAWfnh6iTX1ZSyLD8xY38rAiawTSkTHinLaq3sUvGsEjS1gmRb
    aqK7lwc0bMzkaEQblhnE0Cj80vpAWFC+91iwuEoLvsN89Xtos6iVxXR28v8e4Y3JrkAfEA
    RjsQ37UATdi/qA95+BnXKZZvxoV0EVpHNw6MTTgF7Ni+WKqD5LyUVKBUx+/9gC+cDkmEo/
    pzcay06RUCC06xLAE1AuO0TD0tBGOst4A0Rk+zdDidfO14SHqWzy1FyHTUgWhnEKmzN4UL
    ae9+lYgexRYDs45O2qNGO7ZyE5ZcxwQmGiBy2TJrFOfxkmA3YB2RYtgDnldy6T4nib2rCi
    lMONWXhCxHte5k3iyEYYw7Jci8fKXFVk0jDuh1gS6FACaSU1Hgvi8SQNiUvq4IQs7KHaDt
    ggm/hcNIj2NS4e6xkMteCkE54EyZpwY/hBJz2hqi1/y6TQPxp/9T2HSJlU4HHkI1Si43ym
    dWmfuNoSWe5iVUQh+iR7Gm3uFaAEyMYwpOQ0nrf+ReIpTWjK9SrsGbNPyvQtySe4kA93c4
    XNmZLG6L7NDVmt6B+ITtDEf4vFrmVGWO0kDQRJ23XfKCXB1rZ8xl+Jrui1Xl67nisio47t
    UcUPD1crDtIAt2Ghq33h1kMfUggAj4cil4wcbhNocz6OZXtZOao5r0n+LlMA
X-ME-Proxy: <xmx:ijsta5WJw_DbUonL3glSAPMMB0Ri_np1bQ8on1sP7gRDvNM3NOjplQ>
    <xmx:ijsta1gxfoU1owlcdtjtl0848yxA1BdlMqTOeXMvb10E1Sg5s89jlA>
    <xmx:ijsta7iuEcdINeUN3Zml_oFYiVMUvN75HSrAfOjuTXHEjnu9v8x1Xg>
    <xmx:ijstayuNxmnV1fmKPaZJGTDLc4t6yig2eAUAgruTJoiwrRAqC6pxKw>
    <xmx:ijstaxtwwuamPfQWQFEfNEQVdJJ8-HqbRu7xg52pUMq6_ZJAMy97o18Y>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id AEA50780070; Thu, 24 Dec 2026 10:34:34 -0500 (EST)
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
X-ThreadId: AsOjqsYtOsWZ
Date: Thu, 24 Dec 2026 10:34:14 -0500
From: "Chuck Lever" <cel@kernel.org>
To: james@jamessawyer.co.uk, "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>
Cc: linux-nfs@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Eric Biggers" <ebiggers@kernel.org>
Message-Id: <181c1b37-bacd-45aa-9c91-6edb515e7b5d@app.fastmail.com>
In-Reply-To: 
 <20261224-sunrpc-ipmap-siphash-v2-1-90ff74b5e154@jamessawyer.co.uk>
References: 
 <20261224-sunrpc-ipmap-siphash-v2-1-90ff74b5e154@jamessawyer.co.uk>
Subject: Re: [PATCH v2] SUNRPC: hash auth.unix.ip entries with a keyed hash of the
 whole address
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, Dec 24, 2026, at 9:11 AM, James Sawyer via B4 Relay wrote:
> From: James Sawyer <james@jamessawyer.co.uk>
>
> hash_ip6() is hash_32(ipv6_addr_hash(ip), IP_HASHBITS). ipv6_addr_hash()
> XOR-folds the four words of the address and hash_32() has no key, so a
> client that owns a /64 can pick source addresses with the same fold and
> put every one of them in the same one of the 256 buckets.
>
> Entries are created for any client address that sends an RPC with a
> non-zero procedure, before export permission is known: rpc.mountd
> answers "no domain" and the negative entry stays for its ttl, 30
> minutes by default. Every lookup of a new address walks the bucket,
> and insertion walks it again under the cache-wide hash_lock.
>
> On a 2 vCPU VM running Ubuntu's 7.0 kernel with nfs-kernel-server, after
> 20,000 NFSv3 GETATTR calls from different addresses of one /64, a lookup
> for a new address took on average 14 us when the addresses were random
> and 689 us when they shared a fold.
>
> Hash the whole address with siphash and a random key.
>
> The problem was found with an AI coding assistant (Claude, Anthropic)
> while auditing unkeyed hash tables in the kernel. The assistant also
> wrote the patch and this changelog and ran the measurements above. I
> have reviewed all of it.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

  Fixes: f15364bd4cf8 ("IPv6 support for NFS server export caches")

might be a better fit.


> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> ---
> Found by reading the source with LLM assistance. The timings above are
> from a stock Ubuntu 7.0 kernel; the patched kernel was built from
> v7.4-rc1 and booted in a VM serving NFSv3, but I have no in-kernel
> timing comparison between patched and unpatched kernels.
> ---
> Changes in v2:
> - Disclose AI assistance in the changelog.
> - Reword the comment to describe the current behaviour (Eric Biggers).
> - Hash with siphash_4u32() over the four address words (Eric Biggers).
> - Link to v1: 
> https://patch.msgid.link/20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk
> ---
>  net/sunrpc/svcauth_unix.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>
> diff --git a/net/sunrpc/svcauth_unix.c b/net/sunrpc/svcauth_unix.c
> index a68fe44d1f62..dd259da7dcdf 100644
> --- a/net/sunrpc/svcauth_unix.c
> +++ b/net/sunrpc/svcauth_unix.c
> @@ -11,6 +11,8 @@
>  #include <linux/err.h>
>  #include <linux/seq_file.h>
>  #include <linux/hash.h>
> +#include <linux/net.h>
> +#include <linux/siphash.h>
>  #include <linux/string.h>
>  #include <linux/slab.h>
>  #include <net/sock.h>
> @@ -117,9 +119,20 @@ static void ip_map_put(struct kref *kref)
>  	kfree_rcu(im, m_rcu);
>  }
> 
> +static siphash_key_t ip_map_hash_key __read_mostly;

Two agentic reviewers have noticed an information leak:

Each netns has its own auth.unix.ip cache, and its channel and content
files are owned by the netns owner. An unprivileged user in a user+net
namespace can write millions of addresses into channel (cache.c has no
capable() check) and read content, which lists entries bucket by bucket.
That reveals which addresses collide, and the same groups collide in
the host's table.

The suggested fix is a per-net key in struct sunrpc_net, filled in
ip_map_cache_create() using get_random_bytes(), and passed to
hash_ip6().


> +
> +/*
> + * Hash the full address with a secret key so that a client controlling
> + * a /64 cannot choose addresses that all land in the same bucket.
> + */
>  static inline int hash_ip6(const struct in6_addr *ip)
>  {
> -	return hash_32(ipv6_addr_hash(ip), IP_HASHBITS);
> +	net_get_random_once(&ip_map_hash_key, sizeof(ip_map_hash_key));
> +	return siphash_4u32((__force u32)ip->s6_addr32[0],
> +			    (__force u32)ip->s6_addr32[1],
> +			    (__force u32)ip->s6_addr32[2],
> +			    (__force u32)ip->s6_addr32[3],
> +			    &ip_map_hash_key) & (IP_HASHMAX - 1);
>  }
>  static int ip_map_match(struct cache_head *corig, struct cache_head *cnew)
>  {


-- 
Chuck Lever
