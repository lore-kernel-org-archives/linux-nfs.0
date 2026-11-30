Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005271;
	b=iR97Ts5ZlDyoiZFoiFyk4rpCx5P3zOXrr7QW4Xew2TklRRyP/M7t7Qx3uLLgMxxkZR9Y
	 +yLi8E1od2IzEIl9T/J7Wq16sNhDcaEigcq1oKqSIz8+/kuPhwl5QI60itXxh5BQtQlpL
	 M72FUllGbcTUSD/pfGue/3/a54GJHBBr1hUOnwZsTE78Ogs1TwvRb94oeclSj/6G3ERDA
	 2Ev+RWrMB1RwRn+esP8svfZgDTJFOOtk0voMgyMb4ChuOk1i3X5TqMm+mTcDj653i2U5X
	 uBjJuTxQkvQWS6bk6hfGHlZVcvz734a3/1NgJm7y398641WoxtU1O1ZlkYvOohW2AZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005271;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Content-Type:Content-Transfer-Encoding:MIME-Version:From:To:
	 Cc:Subject:In-reply-to:References:Date:Message-id:Reply-To;
	bh=a6A1eQDLRISC9PJvKfCenuSpyvPamIA8Le4ECIizzps=;
	b=E3rXEIBD3Pue9TIs+txqBOJUevFw7Ccb8WdfTd/h+juNi5PXnk8/ao+YM/UWL3+Vc6ir
	 ARdIqKsrXu/w2qjhJRhzMg8tvsT9SW0ot6bb+LAWo1gqiBPYq+ygHz0Rl1X01ZQqv/fkC
	 0z/c94l0vfyxxecszUHyaxPjytmFpyrxrSAQp4DlGVPVeuC1iebPM9IXIrY8kNEfEndIT
	 WpfuAiEFOo96yKX0qE1XMAyBEcmHT9MtZMf3vVnPHQ8F+wHx2BpEoffMwk+1Ywj/R44zK
	 iOn5ds6uNgVEmbR0oo8MnTjPez5VvR0AJHP/0alKcyIRE9si4RYqBPMpV8QcKM8WZ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=tlreFRhD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=JwzCFY4O;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB602606A31D
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 02:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB602606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=tlreFRhD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=JwzCFY4O
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id D65531D00554
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 21:21:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sun, 29 Nov 2026 21:21:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to; s=fm3; t=
	1796005269; x=1796091669; bh=a6A1eQDLRISC9PJvKfCenuSpyvPamIA8Le4
	ECIizzps=; b=tlreFRhDet81prIux2yIOvsBMxLkkEe44Tj7tRpArx9RHZ5YaUn
	q2DEevvt+Bvf+M3koaIyifdgCXSmDLHJCPOEQGMaP7xFEnntrCm9ZHwa+cl+dyx3
	4z97NOaLrh7TEO29lWiC4ddS1lYjj1tY3ZfOw7x7dJkscpjMAt64XOlht24RPf8L
	+PGiSrx5A7FT5wjjomv85SuOswknu909nb1dgvphSabQeL7c2nduvFA+AQaV/67S
	nFmubAsg23CzEZcqB1hjvgJfKXpWjtSP7RAnUIvkZFgSkaerC9u7VHc3OwrH1Hmg
	4pdPskUn9yfjYuaw2cR87GOwnbDddyMApkw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796005269; x=
	1796091669; bh=a6A1eQDLRISC9PJvKfCenuSpyvPamIA8Le4ECIizzps=; b=J
	wzCFY4O72Duqqm8UvJo1bGO/2wbD3iDq7ktLWpNow99OTH25hS6b5fy2LaogNfyq
	NI+PhGRJolEE73IFb8gMcAPjisj0MztNDgj10Za0J6x1YrS31FgQ9mHGvTADlqb2
	K2bgYCdY/Ti1HljfD2xrHbpnWPY156ZULnaZEKsYHDZef/uFqgDY2SZSEWPakY3R
	GwugCbyBQbj9qSVGBEGvSCosaFoFlEbKMLhIp3vbC7u7ua+28xQUfFuTZDE7jxzr
	l6HE9PT16cbGuJ12jfMraX96mbbtTbMwu/Sre3dndyUuFJ3Tf2OOPUNOBaPzMnyW
	np0xWemANcZX0GVnX6JyQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796005269; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hKTdxBEW7aSZ8UJK/E7Y2OINla42B3GKRVVeacHPG3OtlTK
	5acGncIRPg1a/Sno11S8suuVd86ba1wT0IBbGPPal15nU8QSRvbVD+vCYtrYKvEs
	nIzNAgjOgXwqrCuUs68qHAhfuP3a5GlQxUhm51DVojNxYlrUyM+v+xfuHNhkDlqP
	IfO7zby1TvEiW4dshWqzPWr7hnQOEPzprehNjxr831/ZLiYM797jx/bBEXS0uq9Z
	9yUX9PxypKwErOywd98Oz5euOOiNJcxhZxmPopFbXc3fHLkwHgWfMhHR+2dILFMz
	dJNzSuUyHFUmm2BbdiHdPN4kStXs/aD+Loc53GA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,reply-to,
	subject,to;
Message-Instance: m=1; h=sha256:0ZiYou4xCjF/jB9Fqk84Y9UHxNBanXBlhpwTF6EL5ag=:/QisHoEDEGWcCc5jE/Tw+y47TVdqcUrWWdJu6BS5sdQ=;
X-ME-Sender: <xms:ld0MayyFFRFs333lEg1yhHcvT-0iTc4ClHjJIp-sz8lnUJueD_dmzA>
    <xme:ld0Ma1IijKPNvLVg_JdpQ5rfnYuBSJWbyUjYbRndX6OcNHtafXZNqmfwfmhu8gyaj
    IYr5pUT1naL4ayqMdP-Og3aviQpOwgUVf-Y9tfhFPCqW0x0VMc>
X-ME-Received: <xmr:ld0Ma8rbKuxrpjwDHv5DPfqBnB50uX7VqcK5Y16lVn7nmWjQ-DFXZkPLodBg3XZi-Q>
X-ME-Proxy-Cause: dmFkZTELH5Tr8wL1aihsKdxgdUhljfWJdz0SJZM+2NqezsDnjs0Dzia11uxCb0xacTeOPI
    AaAmrzQl6oV6GT6PCzhqzUYinpYGRr8u7i1omnUYYvGyTocWbCAUPTu0ZMbAnXu4SCKnNh
    CeyIwuF/JXxnZJnaQOQlfelDk+tCD0NGWu2q+o/TJFpuEQc4/t+j2HPKTd8xP7ilwJUQWH
    bApXZRgev9WoLkacQybAYMIbRPw96W53DsL9r5Y1+ZRypc3BqUKPJFzDFq3RsSx3uVOIbD
    nqjB/KkYiEYzb/1B0CPfbsGUgE89VNMlx1U4AVXqIzpKPUgqiWjL5fj/AGZRI1G2RmUNCL
    q7Nojfy23iHGd4GbP7yOViBxMdl34rwo5HQl4na4AwPO6Bs5FDdMnJDwg1K3IPWlIAP7D2
    Rszc0V47Z7J0uliKBeUkll3tGuhvdFgMUZEkcvW25uuFKe0fQMLhdceboksJwd8SyUG74T
    JY/sndu3RZDqpqofEHYRBiw5w0kSEsxlMqlGBFQZXTVl1NWDYD8xROKfBhh4RhLjUSH4BV
    WREXJI5mEQCdH79E07JeRn0mUDcIbJszRg9AnNQOYqUtOhRfsHSGck3wIMdtsLxNYDG1PO
    dJrckVXVtHaXcWJjDmu72bTOhSW4fgDS/KYAIM9sPMya6tGvZK219emo8Z/g
X-ME-Proxy: <xmx:ld0Ma0I7kF-R85LUcNOzlX1cnOJN07AjuRiDWDBuY72aJPPn7OmobQ>
    <xmx:ld0MaxRElFdkMLSaDIMZt-I8IeHkZjk-10lT1Tan_jKCW0tbu0sqxQ>
    <xmx:ld0MaztOt51GbkeOhRtSDA-3AWP6IEPmbxNyped655P8yMbmyo4IeQ>
    <xmx:ld0MayaZ8nWM49OYfeF9wwD2Ll-aFUt2GIsChflABcPOrA3T01ktaQ>
    <xmx:ld0Maxnyd3jlgTdCu9X0cPnnNZ4uQYhDkAW4NRFhyyDhp0pR-ETT5Zby>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 21:21:07 -0500 (EST)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: NeilBrown <neilb@ownmail.net>
To: "Trond Myklebust" <trondmy@gmail.com>
Cc: anna@kernel.org, jlayton@kernel.org, jonathan.flynn@hammerspace.com,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH v5 2/8] nfs: remove d_drop()/d_alloc_parallel() from
 nfs_atomic_open()
In-reply-to: <ac903d69faf4545d85500e8ecc8f8763b8879a88.camel@gmail.com>
References: <20261109005504.1804605-3-neilb@ownmail.net>
  <ac903d69faf4545d85500e8ecc8f8763b8879a88.camel@gmail.com>
Date: Mon, 30 Nov 2026 13:21:03 +1100
Message-id: <179600526387.34864.14331273808367111533@noble.neil.brown.name>
Reply-To: NeilBrown <neil@brown.name>

On Mon, 30 Nov 2026, Trond Myklebust wrote:
> On Mon, 09 Nov 2026 11:52:31 +1100, NeilBrown <neilb@ownmail.net> wrote:
> > We can achieve the same effect by causing ->d_revalidate to invalidate a
> > negative dentry when LOOKUP_OPEN is set.  Doing this is consistent with
> > the "close to open" caching semantics of NFS which requires the server
> > to be queried whenever opening a file - cached information must not be
> > trusted.
> 
> Close-to-open is about revalidating a file that we open.  It doesn't
> require us to go to the server for a name that we have cached as not
> existing.  Negative dentry caching is what lookupcache= controls, and the
> default lookupcache=all trusts negative entries until the parent
> directory's cached attributes expire.
> 
> If we hold a directory delegation on the parent, there's no reason to
> go to the server at all: the server has to recall the delegation before
> another client can change the directory.
> 
> [ ... ]
> 
> > +	if (flags & LOOKUP_OPEN)
> > +		/* close-to-open semantics require we go to the server
> > +		 * on each open.  By invalidating the dentry we
> > +		 * also ensure nfs_atomic_open() always has exclusive
> > +		 * access to the dentry.
> > +		 */
> > +		return 1;
> 
> This turns every open() of a missing name into an OPEN on NFSv4 and a
> LOOKUP on NFSv2/v3, on every mount.  execve() also uses LOOKUP_OPEN, so
> every $PATH miss in an NFS directory costs a round trip too.
> 
> Because the test sits ahead of nfs_check_verifier(), it ignores
> lookupcache=all and any directory delegation that we hold.  Today, with
> a delegation, nfs_attribute_cache_expired() returns 0 and the cached
> negative dentry is accepted without any RPC.

Thanks for all that - there we clearly a number of things that I missed.

> 
> [ ... ]
> 
> > -	if (!(open_flags & O_CREAT) && !d_in_lookup(dentry)) {
> > -		d_drop(dentry);
> > -		switched = true;
> > -		dentry = d_alloc_parallel(dentry->d_parent,
> > -					  &dentry->d_name);
> > -		if (IS_ERR(dentry))
> > -			return PTR_ERR(dentry);
> > -		if (unlikely(!d_in_lookup(dentry)))
> > -			return finish_no_open(file, dentry);
> > -	}
> 
> Do we need the ->d_revalidate change at all? Without O_CREAT, the only
> hashed negative dentry that can reach nfs_atomic_open() is one that
> lookup_open() found and that ->d_revalidate() has just accepted. Could
> nfs_atomic_open() return -ENOENT for that dentry without touching it,
> the way the O_DIRECTORY case earlier in nfs_atomic_open() already does?
> That avoids both the d_alloc_parallel() and two opens racing in
> d_splice_alias(), without a round trip.
> 
> The case that needs care is an O_CREAT open that lookup_open() downgrades
> because of create_error (EROFS, or may_o_create() failing).  That dentry
> was accepted with LOOKUP_CREATE set, so its verifier wasn't checked, but
> the parent is held exclusively in that case.

If O_CREAT was requested then we have exclusive access and can
safely do a lookup/open.
If O_CREAT wasn't requested, then ->d_revalidate will have invalidated
a negative dentry if necessary and we can safely return -ENOENT.

But we cannot tell the difference between these cases because we might
have lost the O_CREAT flag.  Unless we change namei.c to somehow tell us
what happened then we need something in ->d_revalidate.

Ahh...  op->mode is zero if O_CREAT wasn't set, and contains at least
S_IFREG if O_CREATE was set - thanks to build_open_flags(), and
do_open_execat, but not vfs_lookup_open() - I'll need to fix that before
nfsd starts using it.

So if nfs_atomic_open() gets a !d_in_lookup() dentry and mode is zero,
then it is safe to return -ENOENT.
If mode is not zero, then it is safe to proceed with the lookup.

So we don't need the ->d_revalidate change after all.

Thanks,
NeilBrown


> 
> [ ... ]
> 
> -- 
> Trond Myklebust
> Linux NFS client maintainer, Hammerspace
> trondmy@kernel.org, trond.myklebust@hammerspace.com
> 

