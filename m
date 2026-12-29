Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579392;
	b=ESBDMBbqt+3Qsmt0Y9kU6iwu5qQpLuB7IoLiSEkkWeducAjV6T27IQPbCaKBkBgrmHuX
	 sa2VQHbAZFWm9QqsEpsG8gQlz3MTYGflK/dXWKuVL0ZzQ2t4fCoqPCEhLR1yBNVt+llyq
	 GSBt7FHyiU4AdT8R2ki6HdxxX3WmARfhsrFAQzkpfKzSHhrf/QJtP4Ce0L119HQBPHS1B
	 b/qlcU+jOC5igNajnrh8O1xja3hTN9RTldhkEXD1/kESaA+33qZUPj41Mlml1r8cTI1AP
	 +PBGbgkm2Pnr7kOcvUBM6IS8OzL/t+ymdWCUHuA8+0Qdi6xq1SaPiBKF+0wjOJVttAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579392;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ugYOD26G0Qo4wIJ+T9k92f5JNUNu8LhYiCroHic73as=;
	b=yFaJYsqCjxP2/Wkg13eiDAjD3iIifTH0eCst72W6t9Gyi6FUccZDfMJF55tG9F/BAiG4
	 GoBqVgKyEtueYro39HUB+k6AEXkd66emtoJuapwIlhD/0cdxK6fJ6rumpKOPBx6488Fqp
	 5OP06CGDOUB38pz/acZZ+xxG8vkGSu2HdcBtJ0jm7186bsAYrAEu7T8L+COZgkrVStVdg
	 o6xURmXF0O4YcuP2EYP7D7AOr+zTIVKp0BeroHOaG71lV+Y4BsVoZ/2t2vKexpjm0cSE9
	 1Hv/ZD3PzT5AA5+g4kbZQ2GNbz663DfQ9KCmKBGNzaXI3rI4j4NAZeQklZE5YXmXIBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ot/g4GM9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F25B8606A31F;
	Tue, 29 Dec 2026 21:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ot/g4GM9
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 09E141F000D9;
	Tue, 29 Dec 2026 21:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798579391;
	bh=ugYOD26G0Qo4wIJ+T9k92f5JNUNu8LhYiCroHic73as=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ot/g4GM9EJLSS75fygIVghOFKKxEPbaSM5X9UFgWPuEX1Wl7ihphWsrOvlSWYQsX0
	 jNcRZ/wHbkHv1YjabfsEIhQL4ewljdt6W+k/eNMtq7uDES9muS1BYVPlq9Izsr3PiN
	 tJlp4LwiKo8ny1ULSLRODG+YHkF0N8c+Bv7ib1aHeHsbArsGQgkHwilSE7VoOdUbuY
	 cscKBmP/aPTRVao90HtjKWuvsGYVJSILIqoL93k9z3ZJO52k7FNCBOg9AErdULIjmM
	 cbhWkSzmnv4O4NUxCNYRNjETiUi9gC3iLIfw0IvKLiY8H+24dudReSvhjvV+mr2F/K
	 eA9v5aV1gspug==
Date: Tue, 29 Dec 2026 23:22:55 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
Cc: David Howells <dhowells@redhat.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>, Steve French <sfrench@us.ibm.com>,
	Jeff Layton <jlayton@kernel.org>, Wang Lei <wang840925@gmail.com>,
	Bryan Schumaker <bjschuma@netapp.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Thorsten Blum <blum@kernel.org>, Tim Bird <tim.bird@sony.com>,
	Yingjie Wang <x-professor@outlook.com>, keyrings@vger.kernel.org,
	linux-nfs@vger.kernel.org, netdev@vger.kernel.org,
	BINAND Nicolas <nibi8z@proton.me>
Subject: Re: [PATCH v2 1/2] keys, dns: reject dns_resolver keys not requested
 by the kernel
Message-ID: <azQkr7Mh0Lwjw17d@kernel.org>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
 <20261229001646.338502-1-titouan.ameline@gmail.com>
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
In-Reply-To: <20261229001646.338502-1-titouan.ameline@gmail.com>

On Tue, Dec 29, 2026 at 01:16:37AM +0100, Titouan Ameline de Cadeville wrote:
> dns_query() requests dns_resolver keys while using the private
> dns_resolver_cache credentials, and the actual lookup is performed by
> /sbin/request-key, invoked via call_usermodehelper().  That helper always
> runs from a kernel worker thread, so it executes with init_nsproxy: the
> initial network namespace, regardless of which namespace the original
> caller is confined to.
> 
> request_key(2) and add_key(2) let any unprivileged process create a key
> of this type directly, with an attacker-chosen description, since no
> ->vet_description() or ->request_key() hook restricts it.  The key type
> is marked KEY_TYPE_NET_DOMAIN, but that flag only scopes key lookup and
> caching per namespace; it does not confine the upcall itself.
> 
> The combination lets a process that was placed in a network namespace of
> its own (CLONE_NEWNET, obtainable by an unprivileged user together with
> CLONE_NEWUSER) with no network devices of any kind, and which therefore
> cannot originate any traffic in its own namespace, still have the kernel
> perform the resolution helper in the initial namespace and read the
> result back through keyctl(KEYCTL_READ).  This defeats the isolation
> such a namespace is meant to provide, and can be used as a channel out
> of an otherwise network-less sandbox.
> 
> Add a ->vet_description() hook that only accepts creation under
> dns_resolver_cache, as was done for cifs.spnego by commit 3da1fdf4efbc
> ("smb: client: reject userspace cifs.spnego descriptions").
> 
> This is visible to userspace: request_key(2) and add_key(2) can no longer
> create dns_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.
> That includes testing a request-key.conf rule by hand with keyctl.
> 
> Fixes: 1a4240f4764a ("DNS: Separate out CIFS DNS Resolver code")
> Reported-by: BINAND Nicolas <nibi8z@proton.me>
> Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
> ---
>  net/dns_resolver/dns_key.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
> index c12bf47d6363..68def1b7596e 100644
> --- a/net/dns_resolver/dns_key.c
> +++ b/net/dns_resolver/dns_key.c
> @@ -14,6 +14,7 @@
>  #include <linux/slab.h>
>  #include <linux/string.h>
>  #include <linux/kernel.h>
> +#include <linux/cred.h>
>  #include <linux/keyctl.h>
>  #include <linux/err.h>
>  #include <linux/seq_file.h>
> @@ -34,6 +35,13 @@ const struct cred *dns_resolver_cache;
>  
>  #define	DNS_ERRORNO_OPTION	"dnserror"
>  
> +static int dns_resolver_vet_description(const char *description)
> +{
> +	if (current_cred() != dns_resolver_cache)
> +		return -EPERM;

empty line

> +	return 0;
> +}
> +
>  /*
>   * Preparse instantiation data for a dns_resolver key.
>   *
> @@ -309,6 +317,7 @@ static long dns_resolver_read(const struct key *key,
>  struct key_type key_type_dns_resolver = {
>  	.name		= "dns_resolver",
>  	.flags		= KEY_TYPE_NET_DOMAIN | KEY_TYPE_INSTANT_REAP,
> +	.vet_description = dns_resolver_vet_description,
>  	.preparse	= dns_resolver_preparse,
>  	.free_preparse	= dns_resolver_free_preparse,
>  	.instantiate	= generic_key_instantiate,
> -- 
> 2.51.2
> 

I think the code change  could be right but commit message
is too exhausting to read. Please write something consumable

There's time before rc2 to do this properly.

Br, Jarkko
