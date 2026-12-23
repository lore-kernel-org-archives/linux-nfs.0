Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043403;
	b=Nkxa3vFC1ukv8uABtjUahSavggcnitJDiS3lZShUC3foJmmzseuqudJmRTnJbuZArHeV
	 YTGZdbYVfPVmGVrmIGW7PYcxITYuJdcDsBEekI/r3Y5FHzPxbMtAWd+PvGXaDBSeudO7L
	 vmTOW6JDczeVsSoDFAbkkcN0OPKCkVmvHmvYR3H6KWNcTGpdG1jHITI4fE2zpw5Wf+mBR
	 +HD8IRPBZ1NQdAYJF/pqML7zdxa1ldtbusMaV7naWCMPf8OYn5moers6Ygm/zAJsSgyzG
	 HLyTBtvRkfeqBVcNIyYF7Eh+WRMX1sXGrOpPPm3V3/MWn3JGbBZRY1577GyOTJvW7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043403;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Q6PLdxrYehLTX6uT2V9fJ8eckdNmmwwornuGtju0aFc=;
	b=JrfugJzC5IsTn7rcdxb/NcQWQfogNVlH7j28t029jbzqbd1e2CTW/Goy1uhqYkBTNqJY
	 MiwaZYj1vuBq4ZSYEyrUiYJ/j39kDEkb7loDbFl8uOk0Kdt7p6GbGbwuS+0LKOHry+UQP
	 L9bHap+BTRIPnVboqh7YfMEPFsFrcsKyqT6QJ+wuVIysflQPLFW/IvmI4k5T4FftcGtzb
	 QWffQkS+GluIrjS0HhuFkde27uvo4mS3XJSLmtElDqM70wis9XYm9YaljIBf00qI9GBUW
	 7EOkxuqAg69K5jLjKl0wS2vc9eQkqMnHB6DyCjeGSygdHuz0EYCoe2KYRBL1cEXppMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYO4A+MK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1D2606A336;
	Wed, 23 Dec 2026 16:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYO4A+MK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D121F000DB;
	Wed, 23 Dec 2026 16:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043403;
	bh=Q6PLdxrYehLTX6uT2V9fJ8eckdNmmwwornuGtju0aFc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=VYO4A+MKXPfvCSvNce8rmtZY0L3LH3ycqKaCRbAW42+tkJ8nzzGx80KN+D2viofrN
	 XmeZXMc9tLElTbgGsZPgjEomiTnS4qOQNuj/ezhNHyDQQsNRT4jSD6NQ/t/muQV6/8
	 UC/4oaP6rf6RHo1N4gVIGdriyAoi52TTzjePfsKrKErV/N4bMZNuCBVMozaEXbGB0x
	 C3j/o1SSacBCthaUU8PGQocj80oG3yZe4WeKmbmGeJiPQzNMTQ2FoSFTKACPzI/iLs
	 cuUE4CSaMfKcr5iZZZSvM9z4ijqPEy+bRkTITerkqyu8DoCjxDzkOpxQ2UNy8RXOsf
	 Sbg6eQNZrBx+w==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 4B848F40066;
	Wed, 23 Dec 2026 11:30:02 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 23 Dec 2026 11:30:02 -0500
X-ME-Sender: <xms:Cvcra473QTX1K8d2L1Sij6hUQd6d9XVEe_MGwYkT4OQ_HCXW33MyZg>
    <xme:Cvcra0vP9iee2auMf_AR-C0OWForrvIQJoYd1dTCP8N28ndsocNV_hCzTtmwprKiD
    pFPHBi4e509QTsJ-XgigT4EanHDvwizHbKuu7OOPmsoQ0BCsZwG>
X-ME-Proxy-Cause: dmFkZTGhrfCI+zaF8aqsc8nu5oJnA0L/H7TF5Mya19ZaOt1imrtMUqtLrgRuoIm1AiJHzC
    2mCystn2IZM7xUaCHQHwb4Ll+dSFRKCd/3+5i6apAp/wytQLwYq7ouGBPSCXQ7Nuf5NOya
    gL8ytdrBdO93aj9hMTd1NDhxV3+nqB1vQhgNzuJm6FVXbgob5T31DF/A78psVCHyhf+aW/
    ViYEbXvsUfwg65DyH8HXrv7YKCT8im9RsZHvSpCuO3brSyfh6iaEMW4wylh9m9wbsqxtQG
    coHqkQNtHGPRvHSyLGAKG+EuI3c6E8NFrYxf6hALxodquGWOpOyl38bXglT9X+va/DbsPX
    SH7nBdrF9dxWEjBHxoutjafeffKhJtMQEZw9T3ScJJ9IreK+lFNtySrMM1CYhl9nesmQYA
    Cy0Hq+eXoBE1C0JDI0oT8+t6v/oqIQKiAukeR5QhRupH32eBUY/tOWRzPX3/CHnfjPY9BC
    UEEKvpqIpYngBYBsj7OcZLlj1WMtleJJmhTv7ExHhqcaAc9kjRKvXfF7FJdt/1k3dEg6Ga
    XEfrGZFs26eCN+p81gOm8I41UU6cXS81mpU1fUinQSsnw1UU9tLWM3sWKe3zsJ+HOE5Hho
    oJWUcEZsaq8kHYyVzUNajnVX19p8b7hBnVGPPvKANP7E+RUJx3P9u3cllfoQ
X-ME-Proxy: <xmx:Cvcra3cDmTa0Ws1l1QM1CShv_YT_TWOflgqsrrmu__7ijUcyjH_T6Q>
    <xmx:Cvcra2mvXe2wdiQGCGf0yRIIolqdH2KUEVF0db7VvnEpYqh8Te5AMw>
    <xmx:Cvcra5BDR8_SwISzdDGHA34Bp8kS2EbYhXL3FUMSlXvqefU6tSyYTQ>
    <xmx:Cvcra4eiA62nRDyNlY68inmgcRhM6vGKt4vLwxN7z3J85gIF4WWhFg>
    <xmx:Cvcra06DsrPeFa3YTYix9KRJe9VJGuX955gVj8Wj4zKqsvvcvEwnFVgk>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1BBA4780070; Wed, 23 Dec 2026 11:30:02 -0500 (EST)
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
X-ThreadId: AJfTloPUX3G7
Date: Wed, 23 Dec 2026 11:29:41 -0500
From: "Chuck Lever" <cel@kernel.org>
To: james@jamessawyer.co.uk, "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>
Cc: linux-nfs@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <cdf8fb24-db3d-41e8-ac2e-6f62f8b53f84@app.fastmail.com>
In-Reply-To: 
 <20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk>
References: 
 <20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk>
Subject: Re: [PATCH] SUNRPC: hash auth.unix.ip entries with a keyed hash of the whole
 address
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, Dec 23, 2026, at 9:10 AM, James Sawyer via B4 Relay wrote:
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
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> ---
> Found by reading the source with LLM assistance. The timings above are
> from a stock Ubuntu 7.0 kernel; the patched kernel was built from
> v7.4-rc1 and booted in a VM serving NFSv3, but I have no in-kernel
> timing comparison between patched and unpatched kernels.
> ---
>  net/sunrpc/svcauth_unix.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/net/sunrpc/svcauth_unix.c b/net/sunrpc/svcauth_unix.c
> index a68fe44d1f62..2bd206c3165b 100644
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
> @@ -117,9 +119,17 @@ static void ip_map_put(struct kref *kref)
>  	kfree_rcu(im, m_rcu);
>  }
> 
> +static siphash_key_t ip_map_hash_key __read_mostly;
> +
> +/*
> + * The address comes from whoever connects, so hash all of it with a secret
> + * key: ipv6_addr_hash() XOR-folds the address and hash_32() has no key, which
> + * let a client that owns a /64 put all of its addresses in one bucket.
> + */
>  static inline int hash_ip6(const struct in6_addr *ip)
>  {
> -	return hash_32(ipv6_addr_hash(ip), IP_HASHBITS);
> +	net_get_random_once(&ip_map_hash_key, sizeof(ip_map_hash_key));
> +	return siphash(ip, sizeof(*ip), &ip_map_hash_key) & (IP_HASHMAX - 1);
>  }
>  static int ip_map_match(struct cache_head *corig, struct cache_head *cnew)
>  {

I'm inclined to take this as a simple mitigation that can be applied to
LTS kernels. However...

The patch's own metrics show the limit to this approach. 20,000 well-
distributed entries is about 78 per chain at 14 us. 20,000 in one chain
is 689 us. siphash therefore buys a factor of only 256. The same peer
sending about 5M addresses instead of 20K gets the same chain length
in every bucket. A /64 has plenty of addresses to spare for that!

There's nothing in the current cache implementation to stop such an
attack. cache.c only counts detail->entries and never caps it, hash_size
is fixed at IP_HASHMAX, and svcauth_unix_set_client() still creates an
entry for any source address with a non-zero procedure.

Perhaps the real defect is the unbounded negative-entry population. A
more comprehensive fix might be one or more of these:

- a cap or eviction policy on entries,
- a resizable table (rhashtable, as the NFSD filecache uses), or
- not instantiating an entry until mountd responds.


-- 
Chuck Lever
