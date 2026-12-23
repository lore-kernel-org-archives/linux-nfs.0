Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060716;
	b=fBvzhLHE19cc8r/0KS6gSsnP+UJKd+CyDV0D7VCGcZjg4FHPfMssJsmZZylzTvaz+6d4
	 iFFqAmufoHn/OHjbSyHH9Fbu8wY4IRSF7IqVcmcsGDjtifPnP0LvDj8Br8BkX2WRyntMu
	 iqsOzRcSyV43GcDfjroNbW+i8aXGKdaEGGDSBdD4ezz3tGjRyQVIP7jNS5rxaRFfJyquw
	 cZqr1TWUhDEW4wTXUvubfi8jWPzvDCBX8p2gDKImz2zpzYvTnn1FoC66PEBxq3/XqcKlt
	 a+MLFAacGKuHu5u6+gkfcTbByBUua45MyVKfo0xaRcaOm+iOpHb5fN4Kj3JKymkD+eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060716;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4mT/+rTBBL3aUy3zlpWlEjCq+YrICJjlq1/T0KA4qPk=;
	b=5Ybcazh4wUpX0SjuA7Uqw+0+IpJgmXsIU47X0pzrMJpwuMqDfiixxf1phumIE9rS7nKF
	 wRxuIku3AIPL8R7s8OrFw3qBFo8bF/lyaKiiYTsLketPW7+7JgUFuHVtuxTdW1GJDwtzR
	 gTNh4D25Mq8MmmIpPXMtlB/N+1TkNws2IGhcFAxtSK/FXX4tcdNVHseJzW1K9IWcWXHiq
	 Yf652tQFEYJkid5fLRP/fEBR16YUiImuZsJcuTCR99CWp6i5CBQCEOWKxOHPr0x/VzQsw
	 mief6qXhj/rRSqDLjV+FgNBrAR7Y6lzBoM31aV4DJqVNC8aIWlzaigvUyqU9L3dD/MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N7Z/5Di2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B49606A31A;
	Wed, 23 Dec 2026 21:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7Z/5Di2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEC6D1F000D9;
	Wed, 23 Dec 2026 21:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798060715;
	bh=4mT/+rTBBL3aUy3zlpWlEjCq+YrICJjlq1/T0KA4qPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N7Z/5Di2J4WKa1jUJ0+Lm/sf+FgTEsoXvaamPgWBlAM/KY+BO+QOPKb3K8whVB8sQ
	 dfYoqtqGmIEp5/BvM33jtjtZN5B7w12zCM9qni3V2OMtpqkfBuHcTmpS2hoDvDFvIs
	 fsFh6awpYpXdS0dgYq6yJpLy3PW8mbv/dn19XuJvr9XauRg5PVN1BjMFPLXd6HVU/+
	 I+P1QaLMejwkjS2kd0oWzQ9cZOPA3RLNSrTYIzeocogUsMK0iyr7xvBgtbZOAxVCRp
	 eAhiuVgFYBwjw1NZNK59IGmWFr7IR81lyi1dAzPWL/ELpWEPvSS6sp2GyqOofWQXIb
	 5JCPWLndW/sjg==
Date: Wed, 23 Dec 2026 13:18:33 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: James Sawyer <james@jamessawyer.co.uk>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] SUNRPC: hash auth.unix.ip entries with a keyed hash of
 the whole address
Message-ID: <20261223211833.GJ6642@quark>
References: <20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223-sunrpc-ipmap-siphash-v1-1-fe6b2c73daff@jamessawyer.co.uk>

On Wed, Dec 23, 2026 at 02:10:53PM +0000, James Sawyer wrote:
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

This comment is written in the past tense and refers to removed code.
Prefer present tense describing the current behavior, e.g.

/*
 * Hash the full address with a secret key so that a client controlling
 * a /64 cannot choose addresses that all land in the same bucket.
 */

>  static inline int hash_ip6(const struct in6_addr *ip)
>  {
> -	return hash_32(ipv6_addr_hash(ip), IP_HASHBITS);
> +	net_get_random_once(&ip_map_hash_key, sizeof(ip_map_hash_key));
> +	return siphash(ip, sizeof(*ip), &ip_map_hash_key) & (IP_HASHMAX - 1);
>  }

For IPv6 addresses, using siphash_4u32() would be a bit faster:

	return siphash_4u32((__force u32)ip->s6_addr32[0],             
			    (__force u32)ip->s6_addr32[1],        
			    (__force u32)ip->s6_addr32[2],
			    (__force u32)ip->s6_addr32[3],
			    &ip_map_hash_key) & (IP_HASHMAX - 1);

- Eric
