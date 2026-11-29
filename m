Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986710;
	b=lXVeg8LyppFnwSyIzqQCTlHwlPbekUbjQnLEUV6KH1GAZSWwO0EUcDmZMIVKJ8e2pzfO
	 3VQr66ap49Opc6KO2ZXC51uff8rtYW+QtGvX7L50yt7Fhs3XBU+2utHKuuqvkcKEy2+y+
	 +qLhwBjkb+zbmIFAYVHi3IslZZMsO1yvRjtUzBLsQ3bY91ApGu2doyg/k4Ze/fzYN+/5A
	 gupU/ra/VwWnsJejupfT/vgx6/0IgvFKx5tyfFVvOS8sEFHMqC2+S9E6gSOp+eq8SQm1C
	 lMe7x3uwbIMTN17HUoZmezadYsmRAWFZ/lVQg/oABtJDz68m6HhUSDRoJExnm0eFhog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986710;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Content-Type:Content-Transfer-Encoding:MIME-Version:From:To:
	 Cc:Subject:In-reply-to:References:Date:Message-id:Reply-To;
	bh=wAHFf9U2suE1UutRlTAmKFvvUkQkH9uATc1y0e6KSxk=;
	b=cjqLIwZ1Q1UhSM+Il9LpzWYXTJ7d+ikqhJDSgzmf7+dOULztTOX4EgFZiqNX2jpywmRz
	 ofB9U/Q1f9j2FWXERwBleoPGTSyuDCqOzICnSQMAozRQ3SMtO6OU0nvXlI6tZLE79hp4z
	 VZkQNMwq5pRpMCwKXWJZXyzmpIEiJrPnJPpQwgpTyeTMpcOKRrPbJG1o/X+oJ9VZSAxAQ
	 f1LITny1U9HQcI2krEfbCZ19UzrIVD57pmcCNi5/VM16X7CP16qvhnXNud6Ro6HmSRGKU
	 iQjy+xJ7tI3I3h+7XfeewcPnyxK0KB9Am08RUykGw6gEOwMiUwYYKCW6AeWbm32VYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=DFE+jZRy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=0Tph8inw;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C34606A31C
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 21:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C34606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=DFE+jZRy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=0Tph8inw
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 775CA7A0324
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 16:11:48 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Sun, 29 Nov 2026 16:11:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to; s=fm3; t=
	1795986708; x=1796073108; bh=wAHFf9U2suE1UutRlTAmKFvvUkQkH9uATc1
	y0e6KSxk=; b=DFE+jZRyggzfy+ap8B7NS960eFkIZr6IdZvL9WGUmb82hIURqas
	bsiv9tqnT26TzGyn227Z4FBOhgsvpyLF/vjNOj41OaTG7codyhfvRj16SPolmxyk
	qa3VJiOTxwbi64d0YyPHWcuBoq0yAMtqMUgOtNRRDkPSgH+wTraxmGYZjdAjIeII
	Gjwhc/CJIC2aFb3T10F/q65eeYAcpA5V+9cFvxb76XMIvfp9/9J3dIF+EEuecH/a
	ALmDotA5anOW8i6at7co9wWiEXg3yk757iEiIG1hL268k1wuOkawP6mYFV9noWje
	kW1CT4dfKC2c7ZnR7sD0owr5m/1N5X4qtwQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795986708; x=
	1796073108; bh=wAHFf9U2suE1UutRlTAmKFvvUkQkH9uATc1y0e6KSxk=; b=0
	Tph8inwDWgZRRcOGC9W1dJcI1o1MqhwI2NVZ+1pfb1oAvZFc7nwRljpx/eIe3vVk
	4wec2JwooErq02OcD/Z0zrUcExGhWhRw4oMnSJJmgyBv+373uq4VcPQ7PQg0n6xr
	jWlLWu2A09mbY9BBW+HtemYObs4Ri6tYBjwAElAbbDtpE6E8tgb3KePEvqOr2zIE
	f0MuNU3wDSAp9/3+2ZZxE8W8yt2VoTrgfCs654RVizGWwwI1Uw0aZhKFEb7xft4W
	VbdeK3r2vuwisCRjUWHznloFQroUndqCRAwzEdP6c0FhUdUeCUMRL/xzXk1FeHZJ
	03XIScZVUI64VKtOggyQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795986708; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hBFaWsVX+LSUhaLyHgxc5oX1oM2vP7FhaH53GJxHEYcj6ZH
	q5Zu+egxU83VF2UogncFOBbBDvNs0mxkdsTTyp7CLp3pt9AAEWN+eD8X7OCRJdlD
	Xpru7D3CsDMyXvjqDBUdcdiv6Ie90XAQSucZnnBlFKsqsZi1aCdQ7ON4VMJIDFhF
	l8YDZwhDD8EmQNMlEBbWZh4iXmfu6jeNoDWOI1ka3DddgtLR1J/ZuR3wFXh/+HgQ
	I/G7hxK6CyJfrStWkL4C3ly3VVvcPR5ZO2pt4SHV42tKb8euV29TUFOJPVM854ND
	p+tqa3Fe+mvOmFLgGFKO+Eydr+G+/3Pob4XzmDQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,reply-to,
	subject,to;
Message-Instance: m=1; h=sha256:X6pTkzY+9uDipEFCjAHPZQZdAjRbeYpLwV0HQGYcWq8=:09WZ/v6my8wEoC8iHSxwyh71HGCdCEc6DMMu54hMMKw=;
X-ME-Sender: <xms:FJUMa8fY2XgYhxnLwxed1DwERvPYfC1gjlr3OB8jFp3UjaXtPrn1Hg>
    <xme:FJUMa1H9JLKJEAAMVUkzuyESaM83YfiqFffKU6yKuTb7d9WPTeDY_8nY6Sb5IvNPD
    3w0XmjUQMB5dfpjxEzpYi1lZmE-TyCCov_Qu0WTu6g0vaAKIis>
X-ME-Received: <xmr:FJUMa100FX1hCDOccJcOFZJVHWCHB7_gVLHf6P3zPuMlwGv83t80P54UsoTQBzvjnKWbGDYZFJQchD_tcbgPpIHxy47IP4Y>
X-ME-Proxy-Cause: dmFkZTEvYkV151a0N6XZ7mIhmwwTHcqMmoSFXNYcExzRAvGkNSuljPa4tVm5NqC2K4xyzT
    98ExjsbSpDruATlJUxJiMO1KHi8BICO1+kB2bsfHU85RAV0y1tjdAlTGQKv3RH3VjK3Aw4
    Wg9JlbY2AkI4mpqC7SmFvgzhsXzYzWQPIFBluVvpQnWa6y5MDlhqEsr+9KGh13lr47IAKp
    G73S6lTJxqJZaqfDxsK60oT59rz4NgVgGsydJJ1Tv1tAFRGf3aZmT0qCN+Fo2h1WXEHTA3
    VPRJzmBou//Jh61U0/Mr98FdY6Y5lRhR4XxFXgB8vP6A2kLVY5rlSsihTLZKS9mOQbgUi5
    GHVhrkLcvtbNWNeeVSZ4RlqAnmdWTNiOyI8m9idRvbqcRMW6X+vADx6Gl07QCgnZ6vGUhc
    dG+BRKjfQvW6Wt8lsS2HyFHvvPjSULOx30LBpP4i91Ia+QayUGpKFzu85SkhVrLrqKdowM
    AfCuO00pS8Y6tmTZ+UMP1Rp0SMtVlaQMxVIN/xMojaw/uPstkyFz0GrCD60CKHEJkNcX0z
    Xellragk/zZ4nYLJ67kuMwVTPXq9b68OSW9usZXVJrJdpCSc2GO2VWlXEGscDDMjGIkB24
    iq2/N9M1cd5H+jYZw49ZPdTX06aBxpLIfOhHMk9Pt/FODkpGSk4kDyp068XA
X-ME-Proxy: <xmx:FJUMa9kDcMDPCWhJ0h7i4DOOOt1ua8v5SjyI9h0nVDXhiwMCBl74WQ>
    <xmx:FJUMa19WSIImFcuoCddK6gBtvAyXKDye75AgZI9QVYpnyY11EPAGXA>
    <xmx:FJUMayp69nuwuXLcB1UiyikqVzQiOoGOknfuiXE-1FLxEB9OAgOJvg>
    <xmx:FJUMa-kHpZrmsNKjjGpeptvk9vqnwl-oQlX7Gu5ec57Y5-BKg3sotQ>
    <xmx:FJUMa4xD5MtUQyu5OYdUpXX_wISDv8208WMzrqDejwOoQDvRvHIyeVTg>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:11:46 -0500 (EST)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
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
To: "Anna Schumaker" <anna@kernel.org>
Cc: "Trond Myklebust" <trondmy@kernel.org>, "Jeff Layton" <jlayton@kernel.org>,
 "Jonathan Flynn" <jonathan.flynn@hammerspace.com>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH v5 0/8] nfs: prepare for locking changes.
In-reply-to: <2ae94011-4981-4507-b75e-cd0d326989b8@app.fastmail.com>
References: <20261109005504.1804605-1-neilb@ownmail.net>
  <179488445814.1728055.9049767251296971441@noble.neil.brown.name>
  <759d7deb-f380-4094-bb6b-35a4db945d56@app.fastmail.com>
  <179494500179.1728055.16539025879082560214@noble.neil.brown.name>
  <2ae94011-4981-4507-b75e-cd0d326989b8@app.fastmail.com>
Date: Mon, 30 Nov 2026 08:11:42 +1100
Message-id: <179598670209.34864.15462677717924964463@noble.neil.brown.name>
Reply-To: NeilBrown <neil@brown.name>


Hi Trond,
 have you had a chance to look at these patches yet?  Is there anything
 I can do the help the process?

Thanks,
NeilBrown


On Wed, 18 Nov 2026, Anna Schumaker wrote:
>=20
> On Tue, Nov 17, 2026, at 2:50 PM, NeilBrown wrote:
> > On Wed, 18 Nov 2026, Anna Schumaker wrote:
> >> Hi Neil,
> >>=20
> >> On Mon, Nov 16, 2026, at 10:00 PM, NeilBrown wrote:
> >> > Hi Anna/Trond,
> >> > is there any chance this series might land for the next merge window?
> >>=20
> >> That's what I was expecting. The patches looked okay to me!
> >
> > Great - thanks.  I was expecting to see them in -next by now if you were
> > okay with them.  When did you think they might land there?
>=20
> I don't know. The 7.5 merge is Trond's turn, and I'm not sure when he'll
> get a chance to start building a linux-next for it. I have been keeping a
> private branch with changes that I expect to go into 7.5 so nothing gets
> missed, however. I'll ask Trond what his plans are next time I talk to him.
>=20
> Anna
>=20
> >
> > Thanks,
> > NeilBrown
> >
> >
> >>=20
> >> Anna
> >>=20
> >> >
> >> > Thanks,
> >> > NeilBrown
> >> >
> >> >
> >> > On Mon, 09 Nov 2026, NeilBrown wrote:
> >> >> In this v5 I've dropped "nfs: fix nfs_call_unlink()" because it enabl=
ed code that was
> >> >> buggy.  I have ideas how to fix this properly but it belongs in a sep=
arate series.
> >> >>=20
> >> >> I've also revised the barriers in "nfs: fix open-blocking with d_fsda=
ta", thanks
> >> >> in part to Jonathan's input.
> >> >>=20
> >> >> I think the rest is unchanged.
> >> >>=20
> >> >> Thanks,
> >> >> NeilBrown
> >> >>=20
> >> >>  [PATCH v5 1/8] nfs: fix open-blocking with d_fsdata
> >> >>  [PATCH v5 2/8] nfs: remove d_drop()/d_alloc_parallel() from
> >> >>  [PATCH v5 3/8] nfs: use d_splice_alias() in nfs_link()
> >> >>  [PATCH v5 4/8] nfs: don't d_drop() before d_splice_alias()
> >> >>  [PATCH v5 5/8] nfs: don't d_drop() before d_splice_alias() in
> >> >>  [PATCH v5 6/8] nfs: Use d_alloc_trylock() in nfs_prime_dcache()
> >> >>  [PATCH v5 7/8] nfs: use d_alloc_trylock() in silly-rename
> >> >>  [PATCH v5 8/8] nfs: use d_duplicate()
> >> >>=20
> >> >>
> >>
>=20

