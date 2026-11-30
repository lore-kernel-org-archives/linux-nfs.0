Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055370;
	b=CqF5VMeNl2c7dfTo4d+eEcvz25fKBmhLV1fhpOO7Q+KRqPe7yf3wD3vbDmxTc6lApHF1
	 qOgkh5lQY34hwHmN6dvw5JazOhekv2rpi+6p2lzPQeESlF/ODVvT3p1JHys9wXKNT/Kwy
	 1QIRVFXxowMLzeGEUDah3OpKgnTSQ1h6a/V+25BRXvaISOGKgPdk/Nqs0ZJS6Hv80+EOB
	 zVtlk7KaySMPLqEWWYaGgCEMI0pmYSRVJApmaalCgpUDvTxIB3VxvrWTVLkq7FPt7RzG3
	 MhC5PmfyNBo8krCaDSlklLl5aF/FGJe5KxM9cltGGAxguqCJjennnKLcedSdP02xXQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055370;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=c4xa6OR3Bksdub4oXiGl0BcVqKfPqQlulVk0UEVIgEk=;
	b=wQLmNbPI4MCWxmKqZJeG+a8tPSqZVL+MOx4VqM1Ar9sRJxtTi6Y3FYISJ1VDgSGVr0L/
	 D3LxTbkhId7rX/ESviszeqJm99wJ/fkex6cPXjtZO79Z3PL+tgHfaUbxM7U9PEh16Yo3+
	 35Et4X9yQ46ALo4qTp9Y8TuSUeUSMnmT2FDKPZUWKBHZx9u5uzrkn5ScX1ZNpdx2G9SQh
	 gYbztTjuDSPqPjgJbOEdQ90AXUfKgCxZ4jxSehxRnImAJGOAoZivCksNWAbpYG81unwMM
	 PHuAQED1uezajRTSAcPPkkiupbPNtsDQslh94IfOZyMCNokN601dc6bSFzLv6d75M0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EN4eUIlG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70EC606A32A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 16:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EN4eUIlG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC8CA1F00924;
	Mon, 30 Nov 2026 16:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055370;
	bh=c4xa6OR3Bksdub4oXiGl0BcVqKfPqQlulVk0UEVIgEk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=EN4eUIlGtbHbubZqUClzb5jTJRpz8IhUScTO4u/Wr4M4mllPfMHlyorTRuubXGOEJ
	 GU96AzlFYHegKSOD5QwILMrvNxhyRICT/eNIiRy5y7rYq1CLs7qAPWTuBqcwzwApGF
	 1VgzQPeiiEOXzmJ21YwTwJlYKKL5A327/1BvLc0pywVL/3q0j4GpnIMwO0lo6Y9hzN
	 0nx/EIyhoy9oN/zL4PcQnQEBfaQwjBE0sjNCBXi2rCXYt6OzBErsHYf/W5o/4LUzle
	 IaDz40oC1gQMKNRXVUiD2MPnE03gPFuB9dHuWJ7wJ7qF4YsncciA/FTX/riMaZeTHs
	 6KUwwmJd0PHLQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 141BDF40066;
	Mon, 30 Nov 2026 11:16:09 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Mon, 30 Nov 2026 11:16:09 -0500
X-ME-Sender: <xms:SaENa2K_wH5vZfRXVMKWjCFo1QtxazjA4FXHqCATh1Z7Ha2WMCgaAg>
    <xme:SaENa49c6ml0dR6qSiQv6Z1KJNCUzfNsx1t-IdracOo1Cft0N-vGF_GBklFOboAqv
    Uz6WXEDx4MdHsoMA7pdgVzsCUqcA7spa-Zu9_i7y4xU6Z8EMJRg-dA>
X-ME-Proxy-Cause: dmFkZTEtUlrAHO8/3BGzdQxnShPSJYratqAIPIe4BWmFRpfNDzTnB2KkXG0y0T2ba+3HqV
    q77+gG1YFcWzt7zNbpcpDpXe+1963KrfLOLpyW9+/Xp8iKSsUc66O7wDKteG0eWg8d3Fui
    9DSZ4L0KWUCdqDmBXamE57X1XAvcizxio9/SSK3kBJlQWTDLFVWgdGIARUw9fPjqPeCHtc
    Di659COdDR+ZEggjvRThJvlcD2QJb0MBsizbGCue+O4bXqEF8rvdIAwHItkamN3cFRR+3a
    B2IMvei2OGnI2vBBjVPOQGOaNmcKqPgRHnkdMmAPlmwIxMb8ujcEFWXfYaaC9BeGhgKWLd
    /WR17cifmJmRNmUhTtAYtRJY6XcbWzBs4tMCI2lnLLw5p7Y66WUGxBfK1vbMocRA6+Xd46
    RuxcgwIHvUIoG4UYaskGGC7+loFYH3Vrh6dGnHpuCijICj0a4CQe0vOryyOfQMocIt4FlF
    ObGpKeorh05Lkh4Yy6jF621RU63ZgFBPLy9ft1OHvlum7eqd4KLM8Le9Dv8kapdMq8sNPX
    Qk2skn6vw6AaAWnb6wB2a6feu70BkQPIuVpAqiHY7E0zaaSa02eeYra5p7243yJ7a+a1Hn
    0zNQrVBfebyucMWGFPdaAYcNLyP15IC0ao4p4hyaNrh199zRqlaDDe6767YQ
X-ME-Proxy: <xmx:SaENa1bmoeR0TTDQpkIv2zklnQw5zI5cUQTrd79uMCzGySiQfJumDw>
    <xmx:SaENa80MysqEJslsPMsf0a3ARu0YYCg6dolTqQvvEToyJWKz1F9Igg>
    <xmx:SaENa4qdijtg4wDSnTVqpqZky6_QB988vo_9-PxWzkpoqcmGzjotPw>
    <xmx:SaENa7P2kkJ4e14VV8ZyWhXgOmHSjBraArPh8KgurOzw_kZq2ZSx0w>
    <xmx:SaENaxoV4nzfv0tCUFGQfWXpSl-PZzVDj9M_coS9AsINlz5pnxiT72tr>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id E1DE0780070; Mon, 30 Nov 2026 11:16:08 -0500 (EST)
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
X-ThreadId: APaguQoqCIz3
Date: Mon, 30 Nov 2026 11:15:48 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jiwoong Wi" <dwdnlzj@gmail.com>
Cc: "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>, linux-nfs@vger.kernel.org,
 bobtobabz@gmail.com, stable@vger.kernel.org
Message-Id: <dded948f-dfdb-4919-aae1-bf84147bcd72@slotpi15m67>
In-Reply-To: <20261130070511.65684-1-dwdnlzj@gmail.com>
References: <20261130070511.65684-1-dwdnlzj@gmail.com>
Subject: Re: [PATCH] nfsd: reject LAYOUTGET on non-regular files
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On 11/30/26 2:05 AM, Jiwoong Wi wrote:
> LAYOUTGET expects the current filehandle to identify a file, but
> nfsd4_layoutget() passes a zero type to fh_verify(). An authenticated
> NFSv4.1 client can therefore request an RW block layout for a directory.

Before the d_is_reg() check is reached,
nfsd4_preprocess_layout_stateid() requires a stateid whose file
matches the current filehandle. OPEN cannot produce such a stateid
for a directory: an OPEN by name fails nfsd_check_obj_isreg(), and an
OPEN by filehandle fails in nfsd_file_acquire_opened(), which
verifies with S_IFREG. As far as I can tell, the only stateid that
names a directory is a directory delegation from GET_DIR_DELEGATION.
The commit message should state that prerequisite.


> Fixes: 9cf514ccfacb ("nfsd: implement pNFS operations")

On kernels without GET_DIR_DELEGATION, LAYOUTGET on a directory
already fails with NFS4ERR_BAD_STATEID at the fh_match() check. The
commit that made this reachable is:

Fixes: 8b99f6a8c116 ("nfsd: wire up GET_DIR_DELEGATION handling")

While reviewing this patch I found that LAYOUTCOMMIT has the same
gap, which does not depend on directory delegations.
nfsd4_layoutcommit() also calls fh_verify() with a zero type. When
loca_reclaim is set during the grace period, it skips
nfsd4_preprocess_layout_stateid() entirely and calls
->proc_layoutcommit() without any stateid.

On XFS with the block or SCSI layout, a reclaim LAYOUTCOMMIT with
an empty extent list and loca_last_write_offset inside a leaf
directory's leaf block passes xfs_pnfs_validate_isize(), because
that block is mapped and written. xfs_fs_commit_blocks() then logs a
directory i_disk_size of about 32 GiB. xfs_dir2_format() keys on the
last extent, so the directory still reads correctly. The inflated
size stops xfs_dir2_shrink_inode() from trimming i_disk_size and
weakens the bestcount check in xfs_dir2_leaf_to_node(). xfs_scrub
will flag the inode. I haven't uncovered a memory safety consequence.
This path dates back to 9cf514ccfacb.

The fix would be the same d_is_reg() check after fh_verify() in
nfsd4_layoutcommit().

Please send a v2 that has this patch with the updated Fixes: tag and
commit message fixup I mentioned above, and a second patch that
addresses this issue in LAYOUTCOMMIT.


-- 
Chuck Lever
