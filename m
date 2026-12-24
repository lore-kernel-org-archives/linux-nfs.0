Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138892;
	b=ErfgTk6dFuseRjUlLeKl8SQnLKeYHQc+4hoemjQk72xFbopR8Sz2Am8dhXz6WTRB4gwE
	 U3nOYYXjafVaMZV6hOuSKq+feglBfnKw4Nu9yIRbiEWnzIRvdZ8mJzw3TVdYnXVx3Vt4G
	 a9r4H72bBbHcSgGBRT//E6SFsSMB15KnLJj4uw1AWTqUdjWHhOcth8XFxNx5DgRVQE4Rh
	 ZkJAUplJdRHAft9bkmGKuJWUVrhkXUaocYmOkQaHFa8agUZtuCcvdD61477niM2oJY6Ep
	 t/DXsPU+j+3ezsZ0dXnk90vpvqs7bZh9AA3qHWGyUB5dwrDbo3oqHb4ZYjfL37vMusw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138892;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=x9kQ4DqhAKfj6JSBoxun385EtedJjBEE0RBDy7zOMl4=;
	b=Fl9A0OpO1Vuqj5urLS7hqkeDs5N+Vb3gimeRx3RlhUYAy30C0AKOKnCaO6pnXnOJeTJy
	 ZphKVnNtu8LXjzExYhbEyHIvLHNylFmOiM/sch6DRr+hNtwZx8OqeIXpdS/f+AdoEi3EU
	 UzBszEXGSmeTMltQOcUbhlOnPhn5ZkNoTMvbw+2/b9lhEkag8uRCEzef1OktZK2sEY96c
	 ULlVVz0ipSv4iROHwuYQdLsjemOEbnQCbCe2QE/bWS2nBEJbB/B9h+ZozOPmQ/C3RsLvr
	 Q0iD3K5LSmb3TxBjNk9Kj7v/RX9yAMmplaBQz2+pXnWpsXbKhdX/Yv0wQ7owP57c3+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dncGB9bC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F124606A31A;
	Thu, 24 Dec 2026 19:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dncGB9bC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C8E21F000D9;
	Thu, 24 Dec 2026 19:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798138891;
	bh=x9kQ4DqhAKfj6JSBoxun385EtedJjBEE0RBDy7zOMl4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dncGB9bC9ZqaPNdHP4uABHJ71/AUCKqGg/ENrrVb0bgSo2vMnIgHC02KKzb1oIgaF
	 DmCZ8yfrXuLA/BxFibXYgYlnm/6g3vrVdDQiO71HQhmrAXG0cGkWK08qmrNshRNBVd
	 UL04VbdumRqk/prwID5bfwl/WySTin4ZvK6cUvqx2CAneJd05+Zj22brPv6Jli3ykq
	 RIg7LzjO5IFk2T2SaYi1KOt1ZQ18mOBMd6ZOTO5R7YUCDPmxiOj+FutAfZh9QNTzKo
	 hUZXaj/KCbYtPyxPPp0uuHSJ+N4ip1p5qCKo0IxqfSbiNY7la+J3qjHnhZAHbzMpqu
	 1fpeLJXr1TkLw==
Message-ID: <166e8f0d86b204b63b290f223c93f83a415b0859.camel@kernel.org>
Subject: Re: [GIT PULL] Please pull NFS client changes for Linux 7.5
From: Trond Myklebust <trondmy@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Anna Schumaker <anna@kernel.org>, Chuck Lever <cel@kernel.org>, Tim
 Menninger <tmenninger@everpuredata.com>, Linux NFS mailing list
 <linux-nfs@vger.kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>
Date: Thu, 24 Dec 2026 14:01:30 -0500
In-Reply-To: <CAHk-=wg1-Wv1crM4dgAKjen8t+a+r51cs7=yzWVS3xnnKSwHkA@mail.gmail.com>
References: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
	 <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
	 <gmail-patch-my0q4mnq.r44ax03t45gu@linux-foundation.org>
	 <67522afd2898fa807fb6145bdc2b39de08e4186b.camel@kernel.org>
	 <CAHk-=wg1-Wv1crM4dgAKjen8t+a+r51cs7=yzWVS3xnnKSwHkA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 09:43 -0800, Linus Torvalds wrote:
> On Thu, 24 Dec 2026 at 09:10, Trond Myklebust <trondmy@kernel.org>
> wrote:
> >=20
> > So... That bug looks like it could indeed happen, and the fix looks
> > correct. However my own little helper points out that there is a
> > second
> > possible loop that would require an extra change to
> > pnfs_clear_layoutreturn_info().
>=20
> See, this is why I sent that patch out instead of committing it. I
> just don't know the code.
>=20
> I'm assuming you'll take care of it. It doesn't seem horribly urgent.
>=20
> If you want me to just do it after all - with your suggested
> addition,
> I can do it, but I'm just about to shut down for the holidays.
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 Linus

I can take care of it, and send the result as part of a bugfix pull in
the new year. Happy holidays to you and the family!


Trond
--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
