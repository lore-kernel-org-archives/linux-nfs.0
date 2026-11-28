Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910167;
	b=FmFZIXRwstxxUYdz5qlrG2MG19rY6jh6Df1d3Ge1xiwQxuenMT1HfJn61AzJbxZoC+4t
	 Eifv6tiHUu3TNz016pNBI0ZxuTymjN3bNnHuA5PtzddydCcst3AMpS2vZuZz3g3zUUnm2
	 bY8u6C0MF1zhO10ZHFwS+v5XQ8OdIBN1mwGtI4wHhOFYS2Z3k/gH6+zcqKA1aJA4XfZmL
	 dQC7PM9X0Clj8UPF2tQduM4uYsY0G9cX9NbBf1Y+s5uF2kwtGuTZd7c5K/tcJ7J6/P7AN
	 BJOLUxn1/vZUOQB3ifZml4WdQzzzPKKsYp1sMvJJPJB7ySkiJOrLGkb8xBo59/Jr4dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910167;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=UqueSNRi2lP2LNF2tjXWM3adZAoVYnXA2igjxH/OqhQ=;
	b=TCJ23TT5FBiS1A6nFG97xTDWmOLAxqfOWCtsfMi4vm6+zs33TIe+EYjdwZDBFqtRVnFR
	 qvw56irg0cZCyTAOcNJ9TgPKSKA9+hcMk0Jueba6A58nSpMuC6yrba4jkKfJlEPDr+9Xo
	 nsxaMbkXhyi4P14BdjQ6PaDMATzrpyDmBf/zdP0LCA+C94cHizGe+MTr6dqRV3QSf+AXc
	 V0TZWnIOxFFFc3eRL+iLbTK6W3bvZhKQtcskULG3cwxFeadp9fwyIhzqBm4nzJfM1fD/M
	 tjqX9kVmf11RbFNBN090xa4oBQG1dyDulFLABm25+wBrHYRdRHiPPaa4HfdNieQAKww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ai1msSsP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75A9606A31C
	for <linux-nfs@vger.kernel.org>; Sat, 28 Nov 2026 23:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ai1msSsP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30B911F000C1;
	Sat, 28 Nov 2026 23:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910166;
	bh=UqueSNRi2lP2LNF2tjXWM3adZAoVYnXA2igjxH/OqhQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ai1msSsPmXd/NZ/UrEr31sQCexu4O91rWszN3TYJ0SOV2MkvKIJPUroliiyAUwhvw
	 B/JHKyJY4uSl8mEECgeubJopJ+TA3HPt+QQ4s24PoLFelz9Ri0StSBUKRfz4bJtKGm
	 l44QhHwTB2FoWtUkIcfG5w3ALvX+hAUuPbI/V/rE0ByopvYGP8NM3iNohw/7iWIyMk
	 +gIRHVVEGw9+6tCmfTZZyskU7eLX28E0Ly2XJE5riEEh2GjsDbSEKL0F6sweSaZaJ/
	 +g231iwsQJqb9JrHT0BKDcG2NJlXwFM17cyqIhPbqqowy7ZEzUHWAhtqHVinm6B1Yx
	 5mKt4SLeBS+ug==
Message-ID: <0447ba2305bb3857646a372f7bd10eb3b69e6837.camel@kernel.org>
Subject: Re: [PATCH v3 6/6] pNFS/flexfiles: write through the MDS while a
 recalled layout drains
From: Trond Myklebust <trondmy@kernel.org>
To: Benjamin Coddington <ben.coddington@hammerspace.com>, Anna Schumaker
	 <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org
Date: Sat, 28 Nov 2026 18:56:05 -0500
In-Reply-To: <237de8be8f7a6bb082e381da0b83a192f1ba91e8.1793627813.git.bcodding@hammerspace.com>
References: <cover.1793627813.git.bcodding@hammerspace.com>
	 <237de8be8f7a6bb082e381da0b83a192f1ba91e8.1793627813.git.bcodding@hammerspace.com>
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

On Mon, 2026-11-02 at 08:56 -0500, Benjamin Coddington wrote:
> From: Benjamin Coddington <bcodding@hammerspace.com>
>=20
> When a layout carries FF_FLAGS_NO_IO_THRU_MDS and
> pnfs_update_layout()
> returns no layout, ff_layout_pg_get_mirror_count_write() returns -
> EAGAIN,
> and nfs_writepages() and the O_DIRECT reschedule path retry the write
> at
> once.=C2=A0 pnfs_update_layout() returns no layout while
> NFS_LAYOUT_BULK_RECALL
> is set, which lasts until the I/O on a recalled layout completes, so
> writers spin for as long as that takes.
>=20
> FF_FLAGS_NO_IO_THRU_MDS is a hint (RFC 8435, section 5.1.2), so while
> a
> recall is draining, write through the MDS instead.
>=20
> Fixes: 1d62e659c0bf ("NFSv4/flexfiles: honor FF_FL

NACK to this one...

Killing metadata server performance just because you can't be bothered
to wait is unacceptable.

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
