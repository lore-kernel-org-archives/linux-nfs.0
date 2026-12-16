Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464192;
	b=MMAlieW2wrV15yHwDCRFRGlZJ+T0lV/pn8H7hR8BsVfWtRTRy4BkM+9wY32X4lJJ7hBS
	 NzRv+ybYHmBUA2GWf8NvdvPN+ysmnmUhsXY29b4tZqtLoPMH1bcSs3KnW3KY03frivdqc
	 H6IyC4MerLMP1u8jpXHp+CRIuerKoWG58wCXw3I3QgQVDgvcQfS37zBWx6uJu3l1oqo8w
	 LgMaBEBU0IXy+Oe9/SxMX+EgTfhRHhHzL24O8Zjg2rDIX0oodCmCQGa6+do/BOG7WIV4N
	 11JUoPWv57VuzFEKj7IE5sXyh9c2FCLRS3cViuQuLpoe8PzPEjPi0K3LF/kImZ6+VyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464192;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=WBbGr1yru81z7wVoMqEEqlyxiV55IsR0fScBehabU+k=;
	b=5ISGKQQdhTu/y5RNJHKP911+LmoWT6f+ONq45kbYqetpJlsurGJYFuUI76lkEN/vClyJ
	 lhKLtJIaNWf3hDBW44biO7CO6365cRebSaKMzugQ6WDXqH+CqtP8rocpOGy/0CWsGXwlB
	 dChMG5EPwWbO7auAWmKdvC2g8FD8JOVXys3a+IKbWA5gY9SwgOHTzrGMnP67eRjzlHSRL
	 0bbdlYULjL2x6FD8ZTF7qAB3vT+KXMn/vaEyFsbJ0FTpJHug1V3G7SBh8gSU23UMX+55Z
	 VXW8B+Y7XUkcd53qmOWrUKSwA17cji011/x5b4/a/BThWmntCrsHxShCNcMP4px57VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbgjjRcU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BAE606A31D;
	Wed, 16 Dec 2026 23:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbgjjRcU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AFE71F01562;
	Wed, 16 Dec 2026 23:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797464191;
	bh=WBbGr1yru81z7wVoMqEEqlyxiV55IsR0fScBehabU+k=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=DbgjjRcUTbVNlFy6RVAdhPD43b9u0Zufrdf6gqe6LJ3cwlU9zVOQX3KBaJVHNqcLa
	 RsfDidOf2FbdXzsDEyb9d0l9JQqYnK8GvtPDUZnjywsDTkS9KMoEyl/T+Qy6QZ4JWE
	 LZWrB5jrblOeHFTRDOJ3nQPrB8R0SFac+csHR1soUByBIfCioLs0yCxC4hfTFh8xVZ
	 pWwhGM8hkJpE2GlBTxAioUk2ZIGKGUBmjIVaT0nbUgo+XRqODyih5pByK9GTFTnKAE
	 nRdeFZIhWSDqL9JcmnTVe4BfCKamkAYNsPzDojm1WzWCz5PVmyv1q9y/tAcYVtQfd6
	 gdoI9YhD3QLlg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 82B29F40066;
	Wed, 16 Dec 2026 18:36:30 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 16 Dec 2026 18:36:30 -0500
X-ME-Sender: <xms:fiAja-QxR2ZFlDJs_Chw8b1-tkr5rkA5BiLlXkGekeWHWEWsOvPDTg>
    <xme:fiAja-np4RQ21bCChN7Pf3fA8Je7WyMCs_mpZCF4EAE4HfX3nEP9YowpCSP-nYVnu
    spG3Cn9ylwBWIfASjvjOhSBJVuCYNJvBAQXmriiMCvbEHzWYADkGBo>
X-ME-Proxy-Cause: dmFkZTEnTYXAqRCgwmnPKG42QHS3/zBdxJAykblsRXJiwHcFGWSFPA1wV+17vxyWwn3bo+
    xFXvsmg+nlJWnKQvz+CQyXqxPqLTSg4/Z3HkjMMEFjWJA9sK8PLZCYoaraC/gbutBG+NBl
    gXk6gfh8Y1vt6zkohrNZ3ot5vf54fA7io2DgH8DQ03sb4ZwD6OO3ML7+Gky5gpVaJyq7D5
    P0EJj1VBGzh9VHim+47LNzYVTdRmGVfEV/B9ba+mlDcUELX/ccSytt1sw7Lc4Un+i0M2Qt
    4tRyQ4QimQ1ukS5G76tYYFvMCyWkZM0Lcsspjtms8RE6DzW1HE0EBmNAMeXe3Zrqk3fGcR
    PHujhCWbRBLOTvCa6HnQsXO+Ankovcd+4ATgwrIxb1FMzJGseIFao1T5WQMzJ9F9vjpEOX
    Cs/dkn66vMkH+GtWSC/Sh56dOaDa1EX1LZiF1puPDBAP93qoXiNq4Vm69xz2WGUPw9NJIA
    gUmrWk3c/+Qrq19qgKNIa5vlHJxw/cS+GXddWygoy60NgGpyl5vfE297NffhZ3o1x1t//S
    36TS+yukPrWz6U8lkKvjSu70I33wwxVUf2YmCtl5zQwRv/TKiiHZy/tObV0u3vGkzQN0wq
    cTgmFdK8ldCVSULBWj5HTcOSIn7NuGkFopgTv9ywkJiBDmOrBqGmprpfGzBA
X-ME-Proxy: <xmx:fiAja7z5dMoufM_iDTAM3jt-dx-P2-BA1_frvBo6n8HsiaCwjyp8lw>
    <xmx:fiAja_0jSQX8TPiVP53Lts4T9H-iU_qxy32HD4USZTnI4Bmy22F_HQ>
    <xmx:fiAja5zZW_1vEOilXRgouOT8dZWBjsNejQwKxHAhYpJHUVh4MLDG4Q>
    <xmx:fiAja8XQ4nkJDgvse3PZu-TrxsNq3rswO4MrVlCEgy6RV7Kxknnf6w>
    <xmx:fiAja9-53VSVaex_WkkdVWew-zyn6JF4acAPeihBJaZqnCmkcRFwSDeB>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 59001780070; Wed, 16 Dec 2026 18:36:30 -0500 (EST)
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
X-ThreadId: AJ2qrmju4uOZ
Date: Wed, 16 Dec 2026 18:36:10 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Shuah Khan" <shuah@kernel.org>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <f1d99e28-f5aa-469b-ab95-7e69e41dc3e0@slotpi15m67>
In-Reply-To: <20261216-delegts-wt-v1-6-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
 <20261216-delegts-wt-v1-6-8651807cda2b@kernel.org>
Subject: Re: [PATCH 6/7] nfsd: count a timestamp delegation the holder wrote through as
 modified
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, Jeff Layton wrote:

A couple of items that seem necessary to address before you might fold
6/7 into patch 3/7:


> @@ -1691,13 +1705,18 @@ nfsd4_clone(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
[ ... ]
> +	/* The CLONE changed the destination's data, as a WRITE does */
> +	if (!host_err && dst_stid)
> +		nfsd4_file_mark_deleg_written(dst_stid->sc_file);

Sashiko reports that when the holder has not set a delegated mtime,
nfsd4_finalize_deleg_timestamps() now overwrites the times that CLONE and
COPY already stamped via nfsd_update_cmtime_attr(). Maybe CLONE and COPY
could set ncf_file_modified instead of dl_written?


> @@ -2758,6 +2790,12 @@ nfsd4_fallocate(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
[ ... ]
> +	if (stid) {
> +		/* ALLOCATE and DEALLOCATE changed the file, as a WRITE does */
> +		if (status == nfs_ok)
> +			nfsd4_file_mark_deleg_written(stid->sc_file);
> +		nfs4_put_stid(stid);
> +	}

Sashiko also reports that if the delegation is unhashed after
vfs_fallocate() changes the file but before this mark, dl_written stays
false and NFSD never updates mtime and ctime. Claude noticed that the mark
is also skipped when commit_metadata() fails after a successful
vfs_fallocate(), or when a failed CLONE has already remapped some extents.


-- 
Chuck Lever
