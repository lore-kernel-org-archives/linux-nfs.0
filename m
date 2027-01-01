Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842876;
	b=xEwhcwkqbzS9uIyQgtKGeH46jzcdrDKw/hD4zzU3DY/DwI5M8QAzcPNeQaT0afaEW7Sz
	 jX9Obo0wICKWTN1K31RfKNaJM9iIGiaYDiGRN8cYU6iVtejPdvpjtKwb/35/Pp2Mti259
	 5hVOtQAu++nx7r+RDdVIDJUpv/4Cw650refBZr9VhDK2I/MP7WTLu3ZTKYOOD5y/InfdZ
	 lPDmTBVXg4jtRYyNUb5y3v3fbppQKoRRnkqtR0/ao7mqLVFnkxYRnGE2uMBxPRfrvSYoU
	 7dNFqW3H9Urm6T5mag10ZuKmjv5rW51TrKyxuuxoYTho2XvTdc1podfbQEAToTTnYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842876;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=xraXmIe96qjwMzzQljH2hGwSOlSNTkmf9LIKLIUKQGM=;
	b=jrpYAKdVBG+o3Cuw/iIQLBj2uACXgvvNAhisJG+yYLO9zS7+yassnWykUogF7qD+cUFg
	 YteoQcuQHDOFDG8ISYylOtOnlovvXWtjv0iZBbaoWkuG2hRNFdpw6QVFaonlskdF+oM1z
	 snf1tLLc90sJ1GHK5r6XpQm08JmHRaMCIlP8wM1EBIrIqdO/Cfms27pX5q7cmVKqtVZku
	 34HK+HOZgajclWW+qCyHETA2607RdXYBprCvAnvZ8DtoLgRUPEjgQMw/EMYed9Dy4Hksr
	 WLBbbBxl23C72Fuw4NT/TGdBSk8Yk4zjBsiOmTYWNSrxKmdxYBNlAz8MLkzzi0RoyNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7myMUsO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C101E606A31F;
	Fri,  1 Jan 2027 22:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7myMUsO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3EE41F000C4;
	Fri,  1 Jan 2027 22:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798842876;
	bh=xraXmIe96qjwMzzQljH2hGwSOlSNTkmf9LIKLIUKQGM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n7myMUsOlphoNYmZVP0QI7CDqWunB5Oe26GrJFyNNOn4LvGh3BVlhJ4ZYQy9KJhEe
	 3/w/SGel3XWVOIrELyRpnVgzCgFfdDVRwkxO0hcUl7oT45GyYcWZlZR8vKkQcLsyBw
	 Yn6g/z8XvviS6yseZ9uqunQRMyE4LysaOVjDpIrv0IBLfzGzFQVMlc2X9ANLJ6f4zo
	 RujN/0lpCo1P4cZDWvCSsXMEeh9NRjoXG1SKkHvf5crr2Se+vLZQ9dh+ve6YrKtwIt
	 BhcIWzpOzqVskCbyY5Dwda+sBA9XMv6FuDbmw5HPJpHZQe/cghh9EwIJPaCfj3AI8f
	 T4McJDAK/Uq0g==
Message-ID: <ac290f3c862c8c60b72eb5c7aacf82d0ec6c2e58.camel@kernel.org>
Subject: Re: [PATCH 0/2] NFSv4: keep TLS mounts separate from other mounts
From: Trond Myklebust <trondmy@kernel.org>
To: james@jamessawyer.co.uk, Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>, Chuck Lever
 <cel@kernel.org>, 	linux-nfs@vger.kernel.org, stable@vger.kernel.org
Date: Fri, 01 Jan 2027 17:34:34 -0500
In-Reply-To: <20270101-nfs-xprtsec-merge-v1-0-fbbeaa262370@jamessawyer.co.uk>
References: <20270101-nfs-xprtsec-merge-v1-0-fbbeaa262370@jamessawyer.co.uk>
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

On Fri, 2027-01-01 at 19:39 +0000, James Sawyer via B4 Relay wrote:
> Trunking discovery ignores transport security. If a server already
> has a
> plain NFSv4 mount, a later mount of it with xprtsec=3Dtls or
> xprtsec=3Dmtls
> succeeds, but runs over the plain connection without encryption.
>=20
> - Patch 1 gives TLS mounts their own client owner string, so the
> server
> =C2=A0 gives them their own lease.
> - Patch 2 makes the trunking code compare the transport security too.
> =C2=A0 Without it, two xprtsec=3Dmtls mounts with different certificates
> share
> =C2=A0 the identity of the first.
>=20
> Tested with a Linux server on mainline (arm64) and on the Ubuntu 7.0
> kernel (x86_64), by capturing the traffic:
>=20
> - Before: file data is readable on the wire in every run.
> - After: it is not, for tls and mtls, NFSv4.2 and NFSv4.0. Patch 1
> alone
> =C2=A0 is enough for this.
> - Locks on a plain and a TLS mount survive a server restart.
> - With 60 mounts of one server, every second one with xprtsec=3Dtls,
> all 30
> =C2=A0 TLS mounts now use TLS. Before, none did. There is one more
> connection,
> =C2=A0 and mounting takes the same time.
>=20
> Two things change for users:
>=20
> - A plain and a TLS mount of the same export no longer share a
> superblock.
> =C2=A0 Each has its own cache, as with nosharecache, so a file created or
> =C2=A0 removed through one may take a few seconds to show in the other.
> - If a client crashes while holding locks on a TLS mount, and then
> goes from
> =C2=A0 a kernel without this change to one with it, or back, the old lock=
s
> stay
> =C2=A0 until the lease expires. This took 73 s with a 90 s lease. A clean
> =C2=A0 unmount avoids it.
>=20
> NFSv4.0 and the case with two certificates were tested on mainline
> only.
>=20
> Not tested: servers other than Linux, pNFS, migration, and Kerberos.
>=20
> Patch 2 makes the second of two mounts with different certificates
> fail
> with -EPERM. Please say if you would prefer a separate owner string
> for
> each certificate, so that both work.
>=20
> I found these bugs and wrote the patches and this text with an AI
> assistant (Claude). I have a reproducer and can send it to you
> privately.

What makes you think these are bugs? Please explain the use case for
why you might trust the network connection to the same server for one
mountpoint, but not the other.

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
