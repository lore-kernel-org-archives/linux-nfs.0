Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744363;
	b=3abG3R30zhlrlt0MFvDVwxwvp9ar7iU0oUiXzxV7ifUBMV3D6ZvCljTiHnPBKXmNOCem
	 Aaww6qZlRavkoG8/8Dm43EPRpJFxZeVJoSVQ+V7Zpb5XhbqWldcvXoQ0uTKDWFdedpYDN
	 ropc1MxIc50RA+/Qi5m7ozvGaycLBfZhuGkJtgLBgzJn8w2CLhzgS0AV1ETfSC5VKPz4S
	 JwHLCT/o1TMsz+nDIH7BxQMiXJY/FzCZuOhHiHu9iPKG4hDRn1cUpl5obc655Yf9yZmTk
	 ArE/NTbQtCfFIswtmX3bvegPBquuErIJ23ugrVfVJhTmdxRegkkhRSbJIvOeU9EZXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744363;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=p9fDficuZdqCRnRQKYt4SVT5GJ3RSGVHGcFlrC2KwPk=;
	b=U9RxY4eSMcJeMJodEIG5Gm6xHXAMSoJe4hkjP+JcWTp9N9pSlXyOOfuwBNOWLNKFJHS0
	 Q0i4rBygN9ZIy2pxm6HRYglLDw0W7mvZTiQgOqEgNqhBO5Vv4VqHZbkVpm8aNMHprCNOH
	 kTOxU4atmnqOo2ACT7w0nBgOWyefLBbxZwe2s3+wavt3pXRGBcP7mKGIdBprbljhqlCmR
	 UuktelV2xTem3QQwknHv0hHcrsWNap0DIikygaqvVeserz1islimVe9ululX1xmcSZ498
	 wRf9OO/ys8Ib4BEFSf9fzJ1ahodMxRN7kEuns6w5TE7WHD6xtp6fgrNiuN2usK2LX5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4+IM17J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F8F606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 15:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4+IM17J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1A11F00A06;
	Tue,  8 Dec 2026 15:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744363;
	bh=p9fDficuZdqCRnRQKYt4SVT5GJ3RSGVHGcFlrC2KwPk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=B4+IM17JLAsaXmqnoXCZPukdBqgOADaQcTb372GPx/m1ZM+n64cHy0qeh/u6p6a+v
	 RknUZr4Hmx2rVSI6T2+fkD40SjzO8SFQXTkWv/TOKZQkbeqvep8VElspUfD2sG5dO8
	 T2Yp4Cg+gVLdivkdfjMY8+xWOTJRY3f3aeyrNCuiSAW/8nMYKUp71shxQnYI0Gr7Kl
	 Xk9RSbqcNEQ2jTyDeCU7YtxLWfYCU6KSZRp9AeEf9U9fNfUJB43OMHRkw43Z+Dkncd
	 +0i6frSy8pj9MDIR40FpqeHYtpx/jGSMfyucXiq283kWb03XQvmgLdq4C6cDd297H2
	 bNto3qPiL1vpg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 358C1F40066;
	Tue,  8 Dec 2026 10:39:22 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Tue, 08 Dec 2026 10:39:22 -0500
X-ME-Sender: <xms:qiQYaznTwR2Zg2HzMizY_m-3ts-lLz_jDJglvU3F_bgSvbbortyHZg>
    <xme:qiQYaxr5ZtGiTDpdyH1pKaVGWkqo3xuGoITNSWntSWYh5j7BeLAVsgiNfIT-hodhi
    OZ-EyP60unROyOoFRtCBMnNz3NfJWAMVCUV67YuErms-fkhBNmsL4HU>
X-ME-Proxy-Cause: dmFkZTFDcznxYD/kEe2O/omXf9kwnzZTu10B5YTDdNl4yHnNjS4vbVf24y+HgOhLxG+Sz8
    senBXoxR9KpHeHgi+KdQjQjfdYWofk4BwlS3c28T8s8dyUyX1bbO6DdSmlXOc9PdpdA8zV
    +uWl4Ft6e4CjpNG6hAFl6Cgv09DPGPu+8jhSmOu5Bh2RQSkpsnP3bTrEhla8YhUIBMlEEe
    UobK34AWgGdW2GvnwqXS2FruMR7ww9UZqvcBOVbRLtwzTmR3gAVazwJIHl+ncBAjBbP8C3
    s1Dm7CwYkd48+bs6NXDlmdhjDiXjYKx6w3+hfJwe/MVcNQqWwiKWRV39Hk+0zEhaEWjQjB
    kpnn3CC0ClWTEWiCFkD0oJnFeIT2rRh1VY0JISsAcN1zZaRkHrbycAa9dmBMlaKzd77ngx
    SwSsylzhNUgkUFnwB5y/u7hK+YznPy6abX8wnEHbBurrQt3ZFeoLxP1+g/G4bMpGiI6f9d
    KQ4eTLhng00BwkZ8SJSg9EGDvAPURPGN4E88W9gbnYJUXegphaCfLZGQIFoWXgiBWRgdog
    K57APkL5pkXxVBwZWEfUVsbaEfkGsuLswSTD7Hpd0UhwcZTHf/q1WivCpWbkpe0/M3g6+D
    0cOUc6VmZs6SDkw/4ftKksoNJ92uGCenuuqFD6tmmIaK3T6kKGHd4zBFJU5A
X-ME-Proxy: <xmx:qiQYa725U40dndxSsyuHtC9A3WPMJTVRBqGwLz5Mt-0UXSRnJj10iA>
    <xmx:qiQYa6iZY5d2WMXRm8nkg1gVUU8S1yWFpJaK5v6BkBdPdVS8Kfv_Wg>
    <xmx:qiQYa8lYXBG16LH4h1OfRvSoBL1xj-MmwNb2dSCNxe4_iVO_4s2bfg>
    <xmx:qiQYa4ZKLvt3bMSPzHDhSMqRk0B8WgjH4_FmQuu_MENX-uIGbE97GQ>
    <xmx:qiQYa_FX2ORQEyEdcaXoVdsPWesfdUjh0KmAeZLufgg-qrmUxG26_D0s>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 18755780070; Tue,  8 Dec 2026 10:39:22 -0500 (EST)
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
X-ThreadId: AarnUgkMEl8J
Date: Tue, 08 Dec 2026 10:39:01 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Mike Snitzer" <snitzer@kernel.org>
Cc: "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>,
 linux-mm@kvack.org, "Christian Brauner" <brauner@kernel.org>,
 linux-fsdevel@vger.kernel.org, "Jeff Layton" <jlayton@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, linux-nfs@vger.kernel.org
Message-Id: <4fb19a99-fd82-498b-adf1-233bf4c6462d@slotpi15m67>
In-Reply-To: <20261208040551.94273-6-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <20261208040551.94273-6-snitzer@kernel.org>
Subject: Re: [PATCH 5/5] NFSD: do not kick DONTCACHE writeback for a WRITE that NFSD
 syncs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Mike Snitzer wrote:
> @@ -1565,6 +1566,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct svc_fh *fhp,
>  	*cnt = 0;
>  	for (i = 0; i < nsegs; i++) {
>  		kiocb->ki_flags = segments[i].flags & ~sync_flags;
> +		if (sync_flags && (kiocb->ki_flags & IOCB_DONTCACHE))
> +			kiocb->ki_flags |= IOCB_DONTCACHE_NOKICK;

NOKICK depends on the vfs_fsync_range() after the loop, but an error
from a later segment returns before that sync runs:

		host_err = vfs_iocb_iter_write(file, kiocb, &segments[i].iter);
		if (host_err < 0)
			return host_err;

Suppose a FILE_SYNC WRITE splits into a buffered prefix, a direct
middle, and a buffered suffix. The prefix completes with NOKICK set,
then the direct middle fails with -EIO or -ENOSPC. The prefix folios
stay dirty and counted in WB_DONTCACHE_DIRTY, and nothing schedules
their writeback until periodic background writeback finds them.
Before this patch, generic_write_sync() kicked writeback for that
prefix.

The client sees the error either way, so data integrity is not at
stake. But those DONTCACHE folios linger in the page cache. Should
we care?


-- 
Chuck Lever
