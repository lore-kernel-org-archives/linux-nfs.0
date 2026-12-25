Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158808;
	b=JJdx9Umwr2USP9HSRtQ8q7EJeZieF+DNzFG/nsTawH9hMpO7o35TxPCFhUgiOFOkPHWI
	 Ol0ve3Xl1BFVvxpjZmBQUgKr8+Uv/UmSqRm2gATxx5b9I4VS+YAv55dcN68C6UOl1GfhD
	 s3e8EWK/0lpDwxlsqvjejnvzj4cNtZFtc0e6cSmv1mx8EhR5yc1+5TZ0yeQpZgBT+Ulzp
	 PHl9iPur+r/3CKAdWoltXiC1aK+3ChSeeUAyRSY70vKTaPKu9xeDhFLqUzUFLDLZMbNGc
	 fCvsfVJKHrA1Tyr9+Ak+aOcoh8hKj2bppeiC2D1yTTRxLZe913cFYbfncyTDcbe3B1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158808;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:Date;
	bh=Lup6PJcDd6MGdpbgtraQzpq/9cN0nnyKwAdkE9gfTpM=;
	b=Mj94PsFd0CEImO6hvgqF3FJwecFthjCSvumUvcKPPanMh0FTSsnfcI/qJqBlvQNf6M62
	 GHt0VOO0nj2NNhsHYsY1YVccwYK/wJrk3E3Yxn2LAz8WWv8acffOiD72Qpvwn/UmLq3IZ
	 IODIP4fb3cxFc2o9piZbs/efFqOU9x67OOues0hNm11uhEw3EEWotQqZy19K4FYco8E8E
	 WRyZEclWZ5QPOsqephyIeO+D208h0ND1N2Jshe5jWaNOWjI5+x8IX8RG7GSqxaMYHD6+i
	 o4BZ9GKvnU2c5Vt4bQF83HXUVBINT1pyKE6TSuYJOP+idnkv3iLsd4MkC5k6pGE/VMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=GdVsdaHF;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DECA9606A31F
	for <linux-nfs@vger.kernel.org>; Fri, 25 Dec 2026 00:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=GdVsdaHF
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id DD162C92FC; Fri, 25 Dec 2026 09:33:26 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798158806;
	bh=YrLjQPWEHHejFicidxz3Aw82BEcL7E5zCJECC/GGunU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=GdVsdaHFmpPVSU0kaCVHpoQaHHNMd8L0QOk2BLCsC13/iq+uoMbdlMFdBQGMUQD3j
	 atIyZjqBlD7nElnPuYdDlLCe+vZ4MNGejIJBlFVQZA2L3R6UReov/Z4lhq9YVru6nZ
	 2+RXPUKxlZsyV9/p6dwth8uXFO5++ZNAy46yfPkB5vYjkCLdaNZ3KaTP0qdwWMVTs9
	 vsigj4wevYLXjwetiuinJMN7Mbo4Ry9EGAfIWNNT7dSu1WqqF979ig7F74tWrA9qst
	 qQfBdTuCRfsnGTFuYnL3CBe33cMtukoFa/i3nNRnxaDC314vupK9HlWbADdQuHGvkB
	 7lcOgyRmtMmvw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Chuck Lever <cel@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, linux-nfs@vger.kernel.org,
 Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] nfsd: read a crossed READDIR entry as its own export's user
In-Reply-To: <179812464404.1482525.11778674611717648771.b4-ty@b4>
References: <20261224050408.5033-1-zakinko@snowrabbit.org>
 <179812464404.1482525.11778674611717648771.b4-ty@b4>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-Id: <20261225003326.DD162C92FC@bambi.snowrabbit.org>
Date: Fri, 25 Dec 2026 09:33:26 +0900 (JST)

On Thu, 24 Dec 2026, Chuck Lever wrote:
> Applied to nfsd-testing, thanks!

Thank you for taking it, and for improving the comment.

sashiko noted that this switches users for every mount point that is
crossed, even if both exports map the client to the same user.  I tried a
patch that compares the squash options first.  A listing that crosses 200
mount points then calls nfsd_setuser() 200 times less, but as far as I
could measure that saves only some tens of microseconds, and the
comparison would have to be kept in step with nfsd_setuser().

So I would leave it as it is, but I can send the patch if you would like
to have it.

Showta
