Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842614;
	b=2wWmayc7f+bHsK0IVS5Bp88K21omckGCqXGN6spOxJGj5DH6EeSambZIxlSPrKdgND3B
	 X846JhNTf85BZa4PanoJDesR6xUn5FJCUjYL0TjFGC9NYsLtYQBNdoXFmlPvtyZBgrPTp
	 AJnd7PBMGdxRPwvMXyTrKI9s53bEiVA3adNUtgnASIHPB00p/ZNXppLQhxvTyhNM+k9Dh
	 UCCxdHKpDPWujezWgSQFVThKjzABYfnK9qo0AQdgtWpFPtLhcGCgVD1Rr3uXVaBMdGi0Q
	 ByotdFkB6VXcXc0KA/BWq3LjzKcm3IBSJ7vsg/vF5qFtJwdgvV2SFeN0vlmuMmVqlcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842614;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=0l8GrfwJJS09xc80r2K6yy8AJAJpR5IdSv8X3sFlx1w=;
	b=uZqIj70TGFC8PA7EH/IXGnCI1Morz0ihbYUb/+5s8dNBnLN0jI2BakrTqlSQyU1eaWN9
	 AhtRpMPHdevzubKIBQRgiHKWt559qTd20l3JiFw4wpHdn2EIX7t4Av+HVgiFwmXk1cufB
	 y8Duzr8dVrtqfCk9yH5BjMQ4IypE8wrlIJ3/mNzCeG+92PjIzClxXG0aWZ0dLgFp/vmW/
	 IyrcyuoTwCT0FUnDjZLDbBeJRvRPT8ZIHa7mvHgVi/cvXpCEse7cZEXO0EM+Lj7uwzALh
	 PLHBWzWBQZXchU46/uCpcTyacSCM6ZlLup3i6ILEDme5XO57RDedFbqOzXOB77FQ9rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtarYH3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA3E606A31F;
	Fri,  1 Jan 2027 22:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtarYH3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D4A31F000C4;
	Fri,  1 Jan 2027 22:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798842613;
	bh=0l8GrfwJJS09xc80r2K6yy8AJAJpR5IdSv8X3sFlx1w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UtarYH3GQRft7tbwzDHYIa2J14MndpCrD+UU+DmVDEnFowg1Z6Hy6tinXhv9Djxbj
	 aapXW35B7m3GqoXFjklGCqM7E4M5R6B7Co386K/J7hHsGbibVGaaqm+W/3XY7v+CVS
	 GB4lnJXnBdeDP5HGuVghWx9CQrp5Iynf/C4W0QJeakaMu2WUW3UXzG3utf2P8Uvjet
	 tRChTII+qg9fg8TxcBzVNxxuVk83U9nCdeg0Q3v0o+bqZr+ywgU/5v3SlkwgpcYxr2
	 kvELl1wYqtD7SMLKAywzHrj49Ch7xPEmsJUok9VwuGRVhjlHVysQ0p1XyuOzOtb86E
	 RASx6XsAcPJ+g==
Message-ID: <bbf6c27681fe49b3ceaa40bf34c723000ca4e02c.camel@kernel.org>
Subject: Re: nfs: use i_size to decide EOF for direct reads
From: Trond Myklebust <trondmy@kernel.org>
To: Quan Quan6 Wang <wangquan6@lenovo.com>, Anna Schumaker <anna@kernel.org>
Cc: "linux-nfs@vger.kernel.org" <linux-nfs@vger.kernel.org>, 
 "linux-kernel@vger.kernel.org"
	 <linux-kernel@vger.kernel.org>
Date: Fri, 01 Jan 2027 17:30:12 -0500
In-Reply-To: <KL1PR0302MB5202FCD4F8E5876259770EA88622A@KL1PR0302MB5202.apcprd03.prod.outlook.com>
References: 
	<KL1PR0302MB5202FCD4F8E5876259770EA88622A@KL1PR0302MB5202.apcprd03.prod.outlook.com>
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

On Mon, 2026-12-28 at 07:39 +0000, Quan Quan6 Wang wrote:
> From 9d796c463bafd456cb992c954c7ca2477035d8a3 Mon Sep 17 00:00:00
> 2001
> From: wangquan6 mailto:wangquan6@lenovo.com
> Date: Mon, 28 Dec 2026 05:53:03 +0000
> Subject: [PATCH] nfs: use i_size to decide EOF for direct reads
>=20
> Buffered NFS reads determine EOF from i_size in filemap_read(): a
> short
> read or an EOF flagged by a data server is handled as a hole and
> zero-filled as long as the offset is below the client's view of the
> file size (RFC 8881 section 13.10).
>=20
> O_DIRECT reads only trust the eof flag of the READ reply, so a pNFS
> data
> server whose backing file lags behind the metadata server's i_size
> makes
> the direct read return 0 (EOF) early, e.g. a 20K sparse file is
> reported
> as 4K when read with bs=3D4096 iflag=3Ddirect.
>=20
> Make nfs_direct_read_completion() apply the same i_size based rule:
> when a data server reply reports EOF below i_size, treat the missing
> bytes as a hole, zero-fill the user buffer, count the bytes up to
> i_size
> as read and do not truncate the request.
>=20
> Also make nfs_readpage_result() use hdr->mds_offset instead of
> hdr->args.offset so that good_bytes is computed in file offset space:
> pNFS layout drivers may have translated args.offset to a data server
> offset (dense file layout).
> ---

Sorry, but hard NACK on this! A pNFS layout is not a licence to trust
the client's cached attributes; that would be a delegation.

The whole point of O_DIRECT in NFS is precisely to allow uncached I/O;
that means that the client should not trust its own cached attributes
like i_size except if also holding a delegation.

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
