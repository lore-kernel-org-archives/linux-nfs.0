Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130953;
	b=mJawztaLkwFBYt4jM+N0ePIy42VTBg1a+qjnVh77IkoR0B5Cw0k1OKUdJLoPGthixSjP
	 5dP0Qc+FQSeVAdms8J5DhBRVNIhE1gIODCrxj/n7I4AluR21Na1sOwpD8bbpWI5D3vbhG
	 mJTdYj/GyeLTTRCbydAlg/UjaokZP8hD8Fr1j+Rbu7LKCHIDS7qotr9aMwVkrJgk3Bs+8
	 U+lmgIP2Lpq7WMkPgxr54g1xdNiU9yaVIR7DMfsHOlBLGq4RRXtAoxBVKCfUPaf42bC8+
	 ayB4lZ0v3iLOXRVwpmoakIXQCui3dba8RJT2xRG5QN7LwSVBlne1VZLJCjhYuUnDDuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130953;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=6m5F0G/E5/xzd/FqGuLJt43HhvQX0CQBV0+7PBLALfI=;
	b=4Ap1aJqIw19kgBdTvMDczgERQRcpqHjICfOG8r/mDKIV67sctXYvjkd+O3O0PFeS7CSF
	 gOOYPvdaOaP+U1VN7w7oxKQCFZOomw5jnYfMt3Wo18Lbk79BqwFNmeaeRHFQ/xEPtfiOy
	 5uNwQk1oGhqmPm36YKVVg6qUB+e9OrAMzerySFSkCxTJ+mCqbBUe05A0uxS7oSuMStG/9
	 eavIe7YLL5e8Wnub9c+Z5elFYFw/iW0EFIdGNjacE39TVEDgOl8+5Xw4uUoHs59rQgEYb
	 B+fuBR4LE/dze6C5Mh3y/yAeBVdJVkENgWqxSKSZEXxB2AHb8pOGZIr7sNF+DydjTxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJanX2Ov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF826606A31A;
	Thu, 24 Dec 2026 16:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJanX2Ov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10B341F000D9;
	Thu, 24 Dec 2026 16:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130953;
	bh=6m5F0G/E5/xzd/FqGuLJt43HhvQX0CQBV0+7PBLALfI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AJanX2OvzWHbRbn8ZTFnaqi5p7zoavYxx2B2vtzQlz7jiwEXtFJt5M3q/n1JCuS3Y
	 qK4n4mcLn9XACzlZ3ns4BuC2I/6s3j5G0rFkfluxc6O1BFG5RZt1YS5HvJC3M/ctmG
	 whwFyiXbVXNT4TdgZ9OVpbtFSCflqjt1EKW9NfdsriEFW0z5rdWoNXdYfYPl8ejNPf
	 +GNG5ygf/djnMoO90beF2I5JCI8Phtioa0l0uocoPs1WHFYWPJdPhHKICbfh/aMoEm
	 5qnDn2Tc3a4i7XUUsbIR1QhtsUAT3OE2CgmHSUyTN+QzF/qH13Xk5euCnVXZj17KXI
	 EIS29ntLnlrCA==
Message-ID: <ee6ecb92331ecdcbce3848752471e07fe22077ef.camel@kernel.org>
Subject: Re: [GIT PULL] Please pull NFS client changes for Linux 7.5
From: Trond Myklebust <trondmy@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>, Anna Schumaker
	 <anna@kernel.org>, Chuck Lever <cel@kernel.org>, Tim Menninger
	 <tmenninger@everpuredata.com>
Cc: Linux NFS mailing list <linux-nfs@vger.kernel.org>, Linux Kernel
 Mailing List <linux-kernel@vger.kernel.org>
Date: Thu, 24 Dec 2026 11:49:12 -0500
In-Reply-To: <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
References: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
	 <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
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

On Wed, 2026-12-23 at 12:38 -0800, Linus Torvalds wrote:
> On Tue, 22 Dec 2026 at 12:32, Trond Myklebust <trondmy@kernel.org>
> wrote:
> >=20
> > Chuck Lever (16):
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 SUNRPC: Split recv_lock out of xprt->que=
ue_lock
>=20
> So because I don't have cool projects like Horse Tinder, I have to
> run
> my AI helper on just the kernel pull requests I do instead.
>=20
> It's not glamorous, but hey, we can't all try to improve the lives of
> the single horses out there.
>=20
> And my trusty little helper noticed something I never would have:
> this
> commit appears to have a semantic conflict with 9d84719d34cb, where
> xprt_mark_matching_reqs_disconnect_on_release() still walks
> recv_queue
> with the queue_lock, not the recv_lock.
>=20
> Anyway, my merge now does the receive queue walk part under recv_lock
> instead.
>=20
> Somebody in NFS-land should really check this all. The fix looks
> pretty obvious - that thing walks two different queues, and it just
> needs to walk them with different locks.
>=20
> But sometimes the next word after "obvious" ends up being "garbage".
> So I'm just notifying any actual competent people about my merge-time
> change.
>=20
> [ Side note: I don't love how the xmit_queue is protected by
> "queue_lock", but recv_queue is protected by "recv_lock". Would it
> perhaps make sense to rename 'queue_lock' to 'xmit_lock'? ]
>=20
> All of this is very much "Monkey see, monkey do", but it looked like
> a
> real bug with an obvious fix.
>=20
> If it's wrong, please edumacate me with small words.
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Linus

The fix looks correct to me. Thanks so much for catching that!

For the record, I am using  my own little helpers in order to deal with
the volume of bug reports and patches that are coming in these days
but, for some reason, both they and I missed this.

Trond
--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
