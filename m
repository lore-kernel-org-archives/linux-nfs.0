Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580343;
	b=G2FLPsGwznhNfT9GfC1ezayc/JLcVsac7gWPo1FKFR0Kk1wVXkdzEMb6u6lB5lNFDsc2
	 OVsZ5Kk/bt4y0eeUsBaioIJ9ba0sSSBD1u5Vxz8Pgz8yy5Zigbz2QBJHep+SvRnLVSk6z
	 6k7B/kzF6BUfm7d5yI7uyiZBaeejiBZPbav/31+utoV7cRMqmq8p204JEGlJRQeoZ9Cub
	 lPvw6TEdNDJ7upgAR4IS8J3OFWTt4xOOsbcEOJ2Oei1AExDg4HIW0fmEzsvYO7gauB3+q
	 xF/6Mna50/WN4Pxiwi2u8q61tQdIKdGdqN4uofCdW58Equf/JcJZbiVyH/uDwQh6Zow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580343;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LF/Vp6Z+Q1j1zc0xDgDlsG1Ai/e7Aq/m9HfiHh4t+hQ=;
	b=g5FyP/wXfMpQc5RRcf+8eFuOoTjsAi2gxmNLO5hFHPz0DO4qOrm/Rn5qe8pazFVHhbvE
	 7OkVy9c7xbjgBuo5ByyaOfrEyEvToEh2jNo/IWkHeq581Wj4MWrL4SkTh1R7J/8v7L4qR
	 477Sx9SetM7kWPtzX1OIPwsNUGWO0JQXL1+Qv9VtQ//Y9k5kzf7X3p//ZEuvOLgqfunOg
	 rqy5MkMiUOIIPFa3kVHYrEz4kwpKvYgi7VVqHTQVi6ZDfqLLVBuPN+TlQrGbhOlrP9z+Y
	 jvNTE5JkcxIfnTuCoJsHLJzBw9QI+sJ7ECqGfb7OesdqBxGU1A713yMRHhPitb3f1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=TlCVXOqk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BhIc4CsB;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D09F606A32F
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 07:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D09F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=TlCVXOqk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BhIc4CsB
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id D96971D000B1
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:52:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 02:52:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797580341; x=1797666741; bh=LF/Vp6Z+Q1
	j1zc0xDgDlsG1Ai/e7Aq/m9HfiHh4t+hQ=; b=TlCVXOqked+Pr/EFP2BKACmnKN
	p4II8nIG7rZWmFwGnKMyV1dUynxOq1gCtuFElXgJFicGIYlMq1OOG/aC4VsC8tvu
	gGdv5z8Rc/MU5n1XDPzklb26TysmMHScMnV2w+TAOpi2EyEL3PJa+vXKe+bS+clH
	3HxyrJ07YZ+DF/h+wB+pqoji94VgpStuH6GGj+AQvCy5du905HairFJH2U/Wlsjb
	njVSkMNd4gYRBYSdlUhFYpE00MXQadmJ7rhyTrv5sC1EUEMfYnUL0Fk1lnly7AmL
	aBV8A2wBodcFHk1HRZxpS1Oe9HvsAUGw8CGte24Q8ANThd2s4P4s9QBrJRLg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797580341; x=1797666741; bh=LF/Vp6Z+Q1j1zc0xDgDlsG1Ai/e7Aq/m9Hf
	iHh4t+hQ=; b=BhIc4CsBFp+x2HFD3saExLZQloPsZqr1cpdwwK/EwVuRYlyt9ll
	CwkEJx/ONNHqhAA1FVfk0+60YI8mCY1Ub7YlzXQEhbBqj4uZdN7m7CZYFt8NaZsD
	7Ri7zuApjCBtUoEu+xqeeXyBai1w0BdLnUM1Em+THTKrbqYiKjTKA4VoeE2PF5g8
	yAPJUFhxzUDwwcWd2cVNVDbT/1+CSk1pNKrT+wAXRvcUSSHEoUkBOHT+1T1O0awB
	sqWRH6gCKv4kKkM2QPBvDkLQAQ0fHHJ4FFHPjEUgMSkRdKanXg7XGRjmAM+VXW62
	AjXDJfE9yQ5f81ycK6zrrAHYBl6JWi6rHuw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797580341; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:CJRO16TQj0VuNBxnJbLZL5rJcsmAWvhTiLv9R8MY5Wsoko9
	HxLJJIsNpgpFReBszrSR/Ws0sUuvI7rDqLOlrLXMJJbqwzceFY/R0zUj5LDP0f1J
	DZvYfRyNBGn4t65hWWeyTSIYAfCwejq6zl63FF+8NF/6QkE6mrK84rYlBqq7AVF2
	mASoGRids/QEosNA037bf9UqdyoPPhadR/k+xHaXx/91YToRiC4E+8jMrTCZ2pLW
	XKDyXoQLT9OlTncjnV3dgT/iJMY5X4sDlqviJGhh+vUBbKAQKSYdB01N48bzzOFH
	SSQ+lbS812YhtAcNd1WJo1J+q/n9OKdghK5WfXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VLX7/mvna9Wgk/7bh9xM3NS5LpKIeXOttPPdXzEJNBg=:cb7HpWeyjcpMDdgghIUFquJ1IFDHl16hv20PJijaPQI=;
X-ME-Sender: <xms:NeYka1MllrncpD2zPPrMsxhDBiSrViAdX2bQV2WJ4Iu_0SYZI2_M0A>
    <xme:NeYkawsSI-royYQUSLd_0apQMu6k95SHqtIsR3I2gRn01cPcBRNGjHRvTIHm0scLV
    PWcxuK9C8pqT0X9a5XbL6NnTqFESAA-lgNS8JroMEBtobWSg6o>
X-ME-Received: <xmr:NeYkay-w56nMSe9i0f9KwCi4idZ3krxv8X2NhnHEpi6HEJG-WzTzhdTMK8s1PsLR8N7_l4gUosXA9scw7NgV-A2L>
X-ME-Proxy-Cause: dmFkZTFt4I5JWQ+k+1Pw8xy9YVoEUhF5rP+RMZYMzydmw6U2LQ8Da37NSldZeG0Ti6bS2y
    qdT1sABOZX2UNPKi3h79aRLYitcpwO94Cn+BT2OvhWFXuBcXdYje2PB/Eip3B34L+YRUAq
    7IZV5FZlLzndmnWBUZdg/dghELkpCvuyEtjqBJeWwf7z21FqeFuksNxUEEKP41IWRIcElL
    5XNkX4ckmnWCx3BL1umRnC9vGhmz15HEWL38cp/adWoVv25fL7U/M7lFlwTL8T4OP496Mv
    PpzG88iP49MNDMon3yviEjUb92LflXDeH5Vh/uWVOMIVHjGB6dEgc8FYWqABUDuM2gPgd8
    ikuqf4jDc5zst1E+RzwU7FaZ1+6uB0WJRDdvE+w3LgpeuLx/5jC5jcOgfuK97m5DjS28IS
    S8K7j1BJ9EP4HQZF0BjHBiR/TmjyW+5wXdHlijU2hXQibpUTsFb6Wu1wWlSIsJbkjmjOai
    HxbHIktcB4ZazsAtDtxKfbBZVc6HK6radMVy6bZqiszdqbOSDK99wvPE4zuJZmrcDhLlGV
    lj4tCmhj7DxujKiofAim+yUUK5R+iOzUptLYpIA9GWe6nqwKGr/xCSneA1zrCNqW6v9vgY
    nWo8cjgApdOSpH0b6Eh/MTrIS8r+6iyM2KexHrps3uC1Fzu5EsxxVMpAHMXw
X-ME-Proxy: <xmx:NeYka0HVXg8UycWe5-xB2F4XT5XgXougnbQnUKHdik2UJ4nbtzQuiw>
    <xmx:NeYkaxTym1Bq5q1bM2DYB-GDqOJmx15wCTwggUoQcFezJVsoAeSyTg>
    <xmx:NeYkayvBSvREFhQfjoDytt8RR4FDOCi6oZxV2JBM6QauEPmvoiszzA>
    <xmx:NeYka-DqqqAQHz1b3yF8HbB5tGolOtzW8iudJQY0iLLq8CJUlXF0dQ>
    <xmx:NeYka7kX-aPjI6tqsQMguscdCZqtbHqczjjzor3GfxxKCssWeDyfhFLr>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 02:52:20 -0500 (EST)
Date: Fri, 18 Dec 2026 08:50:41 +0100
From: Greg KH <greg@kroah.com>
To: Mike Snitzer <snitzer@kernel.org>
Cc: stable@vger.kernel.org, linux-nfs@vger.kernel.org,
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] NFSD: Fix a dentry reference leak in
 nfsd_unlink()
Message-ID: <2026121807-body-wildcat-dfd2@gregkh>
References: <20261217204309.93718-1-snitzer@kernel.org>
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
In-Reply-To: <20261217204309.93718-1-snitzer@kernel.org>

On Thu, Dec 17, 2026 at 03:43:07PM -0500, Mike Snitzer wrote:
> nfsd_unlink() looks up the entry to be removed, then collects the
> parent directory's pre-operation attributes. When fh_fill_pre_attrs()
> fails, the error path unlocks the directory but never drops the
> reference that the lookup took on the entry.
> 
> fh_fill_pre_attrs() fails when getattr on the directory fails, for
> instance with -EIO once the underlying filesystem has shut down. Each
> REMOVE of an existing name then leaks a reference to that name's
> dentry. The leaked reference pins no mount, so the exported
> filesystem can still be unmounted, and generic_shutdown_super() then
> finds the dentry in use (the last line only with
> CONFIG_BUG_ON_DATA_CORRUPTION):
> 
>   BUG: Dentry ... still in use (1) [unmount of xfs dm-1]
>   VFS: Busy inodes after unmount of dm-1 (xfs)
>   kernel BUG at fs/super.c:647!
> 
> Drop the reference before taking the error path.
> 
> Upstream, commit bd6ede8a06e8 ("VFS/nfsd/cachefiles/ovl: introduce
> start_removing() and end_removing()") removed this leak as part of a
> larger rework that is not suitable for stable kernels.

Why is that rework not ok?

> Fixes: a332018a91c4 ("nfsd: handle failure to collect pre/post-op attrs more sanely")
> Cc: stable@vger.kernel.org # v6.6+
> Signed-off-by: Mike Snitzer <snitzer@kernel.org>
> ---
> This is a stable-only fix: there is no upstream commit to backport.
> Mainline does not have the leak since v6.19, where commit bd6ede8a06e8
> ("VFS/nfsd/cachefiles/ovl: introduce start_removing() and
> end_removing()") reworked nfsd_unlink() so that its error path ends in
> end_removing(), which drops the dentry.  That rework belongs to a VFS
> directory-locking series and is not suitable for stable.

Again, why not?  How many patches is needed to do that?

thanks,

greg k-h
