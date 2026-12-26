Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299518;
	b=TfQcpQ9SDWU6wnPPQFo/G3k0r4UR34nW7MV4Zi0BTNt0pgWjukqGLQfuBW2KhQaL3YE5
	 CxBAb9fhiO/BkHJsOQRqZteWrVeZIokUkqR28H8Gq2ihi4GUQ8rjWIPTs5ChJ2PVYkeM/
	 DZfNfRKUZpwsG4Z82M9rIOZNgdxhMfGxbwaGbUjnLz1ctVIHRYzKA2vaF1hQ5hEpFenuo
	 046/Z1qwhRWM4Bc+Ulfr916P4TATEt1Jly5jRYj2OAxKokMdpKZSMhI4bAjjlzLSA+2It
	 EYtUBI1LQui40jFH7WmlzEfm6ZORUGP0R+vPBOyXjnBg4FRGF4HS0MxeGPFheoCXevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299518;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=3zCmGRtQBGaBC8m7Pl1WIg/W6oJUENM7loqh7Xzfb98=;
	b=4JNrjaUBcZdNheyKV3vgcup+DI5Tm7+4d7mje/iCm29IpFNM0iofjBFVOA0xRtxJJOIP
	 h1tiOF4zMZG8Cev7Nq95riRnsaU5x5Pe+RprdleKkXXQBgDpv2BJGmxXClwxd2WBJOEtq
	 ezeCn2Qxx5834DxejvIvOEp/3qAh2eiEl/9TqnFCGGPRVNds09PXdIAm7DxPOIEvp1RX0
	 a2o9na25PnrVNb+awkvl1sUeXSYoE6yJm5pflnF+ZHwSeNIaQeHM+SGbESfwWGrPfScir
	 U2F/GliNjt6USAFI5l46mjypwB9SOhwRZYHcLy5oG3roJbNtbCWxTid5nwirrQHhJ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtU0hbOT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFAE606A31A
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 15:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtU0hbOT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690271F000D9;
	Sat, 26 Dec 2026 15:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798299517;
	bh=3zCmGRtQBGaBC8m7Pl1WIg/W6oJUENM7loqh7Xzfb98=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=WtU0hbOTpkUnKntxbsLrQyUMAHIc+t8T7mFr7TtRzfHDtyDUFai1NAdfr2QctLodY
	 iCaSaREA/ZYzdGC9AjsAfrXoyhttmaRpl5SMxLR+XpyqB0jCQ34grFyKkPpD9Ug4Um
	 v9ChqxE5B1fc6e5uNP/bFui8EBz03Yy+4e1Vmef+xDSNTfbSO7MSd8I5RIM+BIkqto
	 2vr1OLkzrhDtgmUs/0HbNEJfOsjRGlqYioQEEUk7P8hSrx9bPgcMEztMTQq3wu91md
	 p8bffl2fhj8sob4Gsy2x9k18s5yNFdWzPhoKcqyy9Z6M9BryI1DOlyGIJ029ofSgxf
	 3WiqkT1XM4AXQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 8EA62F40068;
	Sat, 26 Dec 2026 10:38:36 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 26 Dec 2026 10:38:36 -0500
X-ME-Sender: <xms:fN8va0mgu3mwy6jyLGCQfoI_XbovxEg6vssCE175o96hzfttOSIMMg>
    <xme:fN8va-qov1O_xCz14d4daLaV-JCL4SePRx5qJRsDe3mJRz3DvRDUxpTSM0J0GBqBy
    vkMLMwIpBNAVEKnrsvN7m7X0wje0AepkmQKm3wGeg8WWyToq__VXA9E>
X-ME-Proxy-Cause: dmFkZTFbDgTcx099+oAyFodbuYmLiVIi+0p5J/azg8D+P2iNkhdg23enX2e3P1Ib1iudIB
    x69qnAZxKdK2hvlAn9F0CRbAisuaVCiFv+n1ErqbIZWtWPUSPvelXcppL9ynqnQFVpMw2E
    yVDZ/lAHUzK7lqvikJdPnzg+hDSqGlLIJh0mL2IKhvECxNJM5Ax9RP9qmYJbIHzHpOihIC
    cYNvKV2VNWAAwhgO6MgMKv3Hwlfwd6WevL+7yVUdyjJoG5csgen7UO/4sjRITV5/rkvF/C
    wKc9eOZj35qb/0uxjEJbom45YWQlB5fb600oONAxqke6SUT4DlwqpU4rwYaXyRYwQoIrRJ
    uokpkeZ0O/HyxMiqMbSxhL6rxps8btE05vcmivM+RMMNr6X7leLr+oOtWFV0cm6yY1qesS
    vz7mvCGVt8hAbBW8YWAy0p/wYsscJ8Fyg/O8FJUQEj/C7921ZH8PjybJV2OQ59oM2NGToo
    YkVCSOQmRCl9nWMVED+gWflBTybu0qVZvvoVzyM8dQ6v3Tc8j2hmrsiULM17ZuobL3Rzhv
    ibLb/8K64elm1sSGYJA1S3DLPpiYR4D2PYNIJ1L+yRTdUeVwM0erk7b3zpvDWfIVKRBE70
    DPVxpvD7Ebd1WeKUm2Lb7zUa19fY0MsDLANxJh4+VznU6YSYgci/tLb7ARZw
X-ME-Proxy: <xmx:fN8va0LOOPKo2eXNXSu6JWnzdKmr_Gn_Nof4siwKS59AhkxuaRBAmQ>
    <xmx:fN8vawDxO4NZRn2kHJqp-NMiEc6veZgRgyt2XoSwswQKu1eYBbdSvA>
    <xmx:fN8vaxu41rYVI9ilsIfjm3YZd9F8AO8ZTWHZnAs1WZKXeCWsIMlV5A>
    <xmx:fN8va2QQ6qJ7EU7ca7XU1qtdlSzD4JD2682W7LmBEN326i9aRxKOUQ>
    <xmx:fN8vawIM5ER3khIipQKbWmRhBRgYt0-VnwtNKur8UG0bnRsJj6Zm7d0W>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 66FBE78101A; Sat, 26 Dec 2026 10:38:36 -0500 (EST)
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
X-ThreadId: AchRiPqrAySg
Date: Sat, 26 Dec 2026 10:38:16 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jiwoong Wi" <dwdnlzj@gmail.com>, "Jeff Layton" <jlayton@kernel.org>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 linux-nfs@vger.kernel.org, stable@vger.kernel.org,
 BoB_Tobabz <bobtobabz@gmail.com>
Message-Id: <0ea5b8bb-66e5-440b-a6bc-0b51103005a6@app.fastmail.com>
In-Reply-To: <20261226132917.73568-1-dwdnlzj@gmail.com>
References: <20261226132917.73568-1-dwdnlzj@gmail.com>
Subject: Re: [PATCH] SUNRPC: serialize backchannel client creation per connection
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sat, Dec 26, 2026, at 8:29 AM, Jiwoong Wi wrote:
> Different NFSv4.1 clients can share a server transport while their
> callback workqueues run independently. Concurrent rpc_create() calls
> can both observe an uninitialized xpt_bc_xps and allocate switches for
> the same rpc_xprt. Each switch inserts the transport's single
> xprt_switch list node into its own list, corrupting the lists and
> causing invalid memory accesses during iteration or teardown.
>
> Serialize backchannel rpc_create() calls with a mutex in svc_xprt.
> Cover transport lookup and creation as well as switch allocation,
> since xpt_bc_xprt is published before xpt_bc_xps is initialized.
> The wrapper releases the mutex on both success and failure.
>
> The NFSD caller holds a svc_xprt reference across rpc_create(), keeping
> the connection alive while waiting for or holding the mutex. A dedicated
> mutex keeps creation independent of xpt_mutex, which serializes sends.
>
> On nfsd-testing 24aebe23e8bed40b365aa68c626c65e1c23e7e55, the
> AUTH_SYS UID 1000 CREATE_SESSION reproducer triggered a KASAN
> use-after-free read on an x86-64 QEMU kernel. With SUNRPC_DEBUG
> disabled, it caused an Oops during switch teardown. With this change,
> 128 concurrent CREATE_SESSION pairs and 128 BIND_CONN_TO_SESSION
> pairs succeeded. Tracing recorded one switch allocation for each of
> the 256 newly created backchannel transports. CB_RECALL delivery over a
> shared connection was verified, including after destroying a sibling
> session. NFSv4.0 and NFSv4.1 mount, write, read, and unmount tests passed,
> followed by clean NFSD shutdown. The test kernels used GCC 12.2, Generic
> KASAN, and lockdep.
>
> The vulnerability research and validation were conducted by members of
> the Tobabz team as part of the Best of the Best 15th program.
>
> Fixes: ad01b2c68d0a ("SUNRPC: Make rpc_clnt store the multipath iterators")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
> ---
>  include/linux/sunrpc/svc_xprt.h |  1 +
>  net/sunrpc/clnt.c               | 36 +++++++++++++++++++++++----------
>  net/sunrpc/svc_xprt.c           |  1 +
>  3 files changed, 27 insertions(+), 11 deletions(-)
>
> diff --git a/include/linux/sunrpc/svc_xprt.h 
> b/include/linux/sunrpc/svc_xprt.h
> index c10dea8c4..f08a077a4 100644
> --- a/include/linux/sunrpc/svc_xprt.h
> +++ b/include/linux/sunrpc/svc_xprt.h
> @@ -80,6 +80,7 @@ struct svc_xprt {
>  	struct net		*xpt_net;
>  	netns_tracker		ns_tracker;
>  	const struct cred	*xpt_cred;
> +	struct mutex		xpt_bc_mutex;	/* serializes backchannel creation */
>  	struct rpc_xprt		*xpt_bc_xprt;	/* NFSv4.1 backchannel */
>  	struct rpc_xprt_switch	*xpt_bc_xps;	/* NFSv4.1 backchannel */
>  };
> diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
> index 2f076b4bf..c39234907 100644
> --- a/net/sunrpc/clnt.c
> +++ b/net/sunrpc/clnt.c
> @@ -519,17 +519,7 @@ static struct rpc_clnt *rpc_create_xprt(struct 
> rpc_create_args *args,
>  	return clnt;
>  }
> 
> -/**
> - * rpc_create - create an RPC client and transport with one call
> - * @args: rpc_clnt create argument structure
> - *
> - * Creates and initializes an RPC transport and an RPC client.
> - *
> - * It can ping the server in order to determine if it is up, and to see if
> - * it supports this program and version.  RPC_CLNT_CREATE_NOPING disables
> - * this behavior so asynchronous tasks can also use rpc_create.
> - */
> -struct rpc_clnt *rpc_create(struct rpc_create_args *args)
> +static struct rpc_clnt *__rpc_create(struct rpc_create_args *args)
>  {
>  	struct rpc_xprt *xprt;
>  	struct xprt_create xprtargs = {
> @@ -626,6 +616,30 @@ struct rpc_clnt *rpc_create(struct rpc_create_args *args)
>  	}
>  	return clnt;
>  }
> +
> +/**
> + * rpc_create - create an RPC client and transport with one call
> + * @args: rpc_clnt create argument structure
> + *
> + * Creates and initializes an RPC transport and an RPC client.
> + *
> + * It can ping the server in order to determine if it is up, and to see if
> + * it supports this program and version.  RPC_CLNT_CREATE_NOPING disables
> + * this behavior so asynchronous tasks can also use rpc_create.
> + */
> +struct rpc_clnt *rpc_create(struct rpc_create_args *args)
> +{
> +	struct rpc_clnt *clnt;
> +
> +	if (!args->bc_xprt)
> +		return __rpc_create(args);
> +
> +	/* Initialize the shared backchannel transport and switch together. */
> +	mutex_lock(&args->bc_xprt->xpt_bc_mutex);
> +	clnt = __rpc_create(args);
> +	mutex_unlock(&args->bc_xprt->xpt_bc_mutex);
> +	return clnt;
> +}
>  EXPORT_SYMBOL_GPL(rpc_create);
> 
>  /*

I also have a patch that closes this gap (not yet posted).

Since this gap occurs only in the backchannel, I chose to wrap the
rpc_create() call in setup_callback_client() with a mutex. Your
approach violates the clean layering between the client and server,
so I might be more inclined to take mine instead. I can post it for
review and comparison.


> diff --git a/net/sunrpc/svc_xprt.c b/net/sunrpc/svc_xprt.c
> index 4e7e49e03..b4374399a 100644
> --- a/net/sunrpc/svc_xprt.c
> +++ b/net/sunrpc/svc_xprt.c
> @@ -208,6 +208,7 @@ void svc_xprt_init(struct net *net, struct 
> svc_xprt_class *xcl,
>  	INIT_LIST_HEAD(&xprt->xpt_deferred);
>  	INIT_LIST_HEAD(&xprt->xpt_users);
>  	mutex_init(&xprt->xpt_mutex);
> +	mutex_init(&xprt->xpt_bc_mutex);
>  	spin_lock_init(&xprt->xpt_lock);
>  	set_bit(XPT_BUSY, &xprt->xpt_flags);
>  	xprt->xpt_net = get_net_track(net, &xprt->ns_tracker, GFP_ATOMIC);
>
> base-commit: 24aebe23e8bed40b365aa68c626c65e1c23e7e55
> -- 
> 2.54.0 (Apple Git-157)

-- 
Chuck Lever
