Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472840;
	b=JBuRcMlUKAqlpPyGRubOQ3p1F6aIbOM2QJHqvBC/rIuxIgjO83n8ZSYJh5ISVvkAiDgv
	 S/ozYyrm/+QexSDBgVv3m7pHB/GGw69fblbVSnKdNe7T2w9PUZHor1WFrodqY0gVSGgl9
	 aAXcjPQrZHf7U18kcLFMoAYif3U4UIRCMN1BrPnzo/TMjIJAtwJer7cppzvvk5vBmNe6u
	 +nlutr+Tzlo6hC0nMFwmPzVv+zPMItqJ0obZLoQuCcellOgTYT1FB1Bxcqd/obvEfmf6Z
	 Y1Y2YvE4VKzKgE4nAQYdA5bZaXgd3oHlPhuRZKpy07UedMz7vZE/nlhSHaZTnxR8wBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472840;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=dXudHx/A7XXMzj7yKsKKKZGerdT+7jSDkyWdzcQ+UOU=;
	b=WtBe0A94VPwO09iBDmcQrnQV+8gC/UT61RkmQXKZmhjyTw5po9eKq3Ctxv10GYFq9WIf
	 z6vgkg5tg59yBmo61giuYuq02t/jEjnACppu8x2FBivCndrgbTSdjwbmIQOY6RMoLcCKC
	 8K6Mb/jg6BwLK7trJvW85f/LYQoK8bI9X5FjvqV7aA6PaW3PGpci537L+uREI2+f/r8Q3
	 VrhN+Prt55DFFu11f3PkiV9GmPz7VNHKK7olAEoErmCfCgGbSp+YRJWUldktrJ9DDLqDT
	 IXDYJRhjg8rwBguvNOreGd5HsX1d/3x6FOEM3fxv3yjouZRZKwtIgqHlgbFxbSSV8eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7Xn+SnX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D58E606A322
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 12:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7Xn+SnX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9BF1F0092B;
	Sat,  5 Dec 2026 12:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796472840;
	bh=dXudHx/A7XXMzj7yKsKKKZGerdT+7jSDkyWdzcQ+UOU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=V7Xn+SnXpNJPRGIdNrMwfNYbfHswlCKWAHpr5Rh3tdMvG10JkmCI9RrdhphK7nq5/
	 tFgG05Yy7UdInCgIod2D4X8wcGBFjvLnuGomOSG5v7p0N1cAZTxx44gkwYWgCE1cuB
	 scJGjjnGkjwbWC3/kPvJukBlDjLBBsbsS1g0Z92jVhFsTj40FkJh5X0PZPcYQYzCXz
	 ldb6AHHrMKNdZQkAAsw4GusXWRSHTh5/Aw7WAy6oMC+k9nzytqWSSQKNSy1SWzHL7w
	 XcPv7nji0el05WCjs/Y+B8Fa4p9eszgTW/cZF+NVsd7EtauWNFWBk0jJNlOV3KiYQA
	 yMYQfGyErrKdQ==
Message-ID: <ca62fae6e66f56957332f69dfc784a5230cae7b4.camel@kernel.org>
Subject: Re: [PATCH] pynfs: retry the conflicting GETATTR after CB_GETATTR
 on NFS4ERR_DELAY
From: Jeff Layton <jlayton@kernel.org>
To: Evan Champion <evan.champion31@gmail.com>, calum.mackay@cdmnet.org, 
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org
Date: Sat, 05 Dec 2026 07:13:53 -0500
In-Reply-To: <20261205050759.2295-1-evan.champion31@gmail.com>
References: <20261205050759.2295-1-evan.champion31@gmail.com>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-05 at 13:07 +0800, Evan Champion wrote:
> A server may answer the second client's GETATTR in _testCbGetattr
> (DELEG24 and DELEG25) and in DELEG27 with NFS4ERR_DELAY while it
> waits for the CB_GETATTR reply from the delegation holder. RFC 8881
> Section 15.2 lists NFS4ERR_DELAY as a valid error for GETATTR, and
> Section 15.1.1.3 says the client should wait and then send the
> request again. These tests currently fail in this case even though
> the server is behaving correctly.
>=20
> NFS-Ganesha works this way. When a GETATTR conflicts with another
> client's write delegation, handle_deleg_getattr() in
> src/SAL/state_deleg.c sends a CB_GETATTR and returns NFS4ERR_DELAY.
> It returns NFS4_OK only after the CB_GETATTR reply has arrived. The
> code in release V15.13 is at
>=20
> https://github.com/nfs-ganesha/nfs-ganesha/blob/V15.13/src/SAL/state_dele=
g.c#L1100-L1167
>=20
> After the CB_GETATTR has been received, send the GETATTR again, as a
> client would. SESSION.compound() already retries on NFS4ERR_DELAY, so
> the test does not need its own loop. If no CB_GETATTR arrives, for
> example because the server recalls the delegation instead, the test
> fails with "CB_GETATTR not received" without retrying.
>=20
> Signed-off-by: Evan Champion <evan.champion31@gmail.com>
> ---
>  nfs4.1/server41tests/st_delegation.py | 26 +++++++++++++++++++-------
>  1 file changed, 19 insertions(+), 7 deletions(-)
>=20
> diff --git a/nfs4.1/server41tests/st_delegation.py b/nfs4.1/server41tests=
/st_delegation.py
> index bfe3f6f..86d3cd2 100644
> --- a/nfs4.1/server41tests/st_delegation.py
> +++ b/nfs4.1/server41tests/st_delegation.py
> @@ -384,12 +384,18 @@ def _testCbGetattr(t, env, change=3D0, size=3D0):
> =20
>      # create a new client session and do a GETATTR
>      sess2 =3D env.c1.new_client_session(b"%s_2" % env.testname(t))
> -    slot =3D sess2.compound_async([op.putfh(fh), op.getattr(1<<FATTR4_CH=
ANGE | 1<<FATTR4_SIZE |
> -                                                          1<<FATTR4_TIME=
_ACCESS | 1<<FATTR4_TIME_MODIFY)])
> +    ops =3D [op.putfh(fh), op.getattr(1<<FATTR4_CHANGE | 1<<FATTR4_SIZE =
|
> +                                    1<<FATTR4_TIME_ACCESS | 1<<FATTR4_TI=
ME_MODIFY)]
> +    slot =3D sess2.compound_async(ops)
> =20
>      # wait for the CB_GETATTR
>      completed =3D cb.wait(2)
>      res =3D sess2.listen(slot)
> +    # The server may answer NFS4ERR_DELAY while it waits for the
> +    # CB_GETATTR reply. If the callback has arrived, send the GETATTR
> +    # again. compound() retries by itself if it gets NFS4ERR_DELAY again=
.
> +    if completed and res.status =3D=3D NFS4ERR_DELAY:
> +        res =3D sess2.compound(ops)
>      res2 =3D sess1.compound([op.putfh(fh), op.delegreturn(deleg.write.st=
ateid)])
>      check(res2)
>      if not completed:
> @@ -586,17 +592,23 @@ def testCbGetattrAfterSyncWrite(t, env):
>      cbattrs[FATTR4_SIZE] =3D size
> =20
>      sess2 =3D env.c1.new_client_session(b"%s_2" % env.testname(t))
> -    slot =3D sess2.compound_async([op.putfh(fh),
> -                                 op.getattr(1<<FATTR4_CHANGE |
> -                                            1<<FATTR4_SIZE |
> -                                            1<<FATTR4_TIME_ACCESS |
> -                                            1<<FATTR4_TIME_MODIFY)])
> +    ops =3D [op.putfh(fh),
> +           op.getattr(1<<FATTR4_CHANGE |
> +                      1<<FATTR4_SIZE |
> +                      1<<FATTR4_TIME_ACCESS |
> +                      1<<FATTR4_TIME_MODIFY)]
> +    slot =3D sess2.compound_async(ops)
> =20
>      completed =3D cb.wait(2)
>      if not completed:
>          fail("CB_GETATTR not received")
> =20
>      res =3D sess2.listen(slot)
> +    # The server may answer NFS4ERR_DELAY while it waits for the
> +    # CB_GETATTR reply. Send the GETATTR again. compound() retries by
> +    # itself if it gets NFS4ERR_DELAY again.
> +    if res.status =3D=3D NFS4ERR_DELAY:
> +        res =3D sess2.compound(ops)

Should this if and the one above be a bounded loop? There is no
guarantee that the server won't return NFS4ERR_DELAY more than once.

>      check(res)
>      attrs3 =3D res.resarray[-1].obj_attributes
> =20
>=20
> base-commit: c512a976d2e3962141f7990845d921ff4f8a03f4

--=20
Jeff Layton <jlayton@kernel.org>
