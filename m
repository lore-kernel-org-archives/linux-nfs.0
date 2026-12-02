Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229670;
	b=rL1ROD9T+juJqvBoqZSZwQawfkjNzeNlrdy41As2DRWqmsylRIbhP1iztNtZoqlTLNx9
	 RsKFSdN2FvE4u/OnEZbLpVQHz75vlZoCncv+Rkpei8cMnp8lw9DVY/2+FrcC/mgQaE/cg
	 MoEF8RTEVP2xLOcMaqxs9xkhcHggMSWKYIeLpetGYVbjlhtsmmXnID2fWZePZCB1PNwRu
	 5foUZI4IhGM/DVdozDMktV7CvpIErJqbow29MwQzxJDyjnUW37q7apqaRJ5tm3UnE7QvI
	 LVNQ59rEkf/6HPN4k4xYeXfL+OA/EiiL0iG2mrXoDuhJpF8vEGTdwnvCKU++ByPvsHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WXZhWAhVrbt93P8efVQtFMOEWNWfFD4hENCyuPwWGkc=;
	b=JTJYQVfiaKVXaakhn55bVkFxfypuNDoa7rapN7LR50vQILIkFrnC8ou9+KzEyn1VwhCc
	 qJ4mjqAmcmsCsNoCP4kWqbUURLiUJ3sLeA/dO0nzwM8qstdQIQ551UKgD7mDRz0Tg8DyC
	 V9R9vUW1/6ID++41Mv0o8I3CgXcvjjBacaNdcOnEAvbFJr1025S7nDjNtU+UlJMxhKMDB
	 w9P1Fp0J3HLR4KaBYH+y9ClHfGUweSYLJe3udVL+EGT8zugz1TdiwEWuASHQ9XjWF/0xz
	 hxvNL07aTw6l6RuAW0f4KjRYBPW3Nq9espgBGh6ug0uRMowgD2OdZw1mAj16prRs7NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnwnjYc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE79606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 16:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnwnjYc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544A61F000C1;
	Wed,  2 Dec 2026 16:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229670;
	bh=WXZhWAhVrbt93P8efVQtFMOEWNWfFD4hENCyuPwWGkc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RnwnjYc6lC1HBiOS1RHdMxfSNIt/2VtN0zRfi4/e6MvKPjOYoMr9XZGwdz9Uj6oqV
	 mHOOtn8EJBEX/nsSMWX4JInYIIq8WTix1uJPUns+cyKugW9z8qZT7qR2RB6QPtWdKw
	 vMZynQJeLGhWPEqp68v3JSZqAZiIDKoMs9LAK1EYLeUmt74VxNJifusivS4Fuoc4Mz
	 /ssqLCxuUZ8H2ON5Q7fRR2IP1mhka2BpMT40sIwb+IY/xH7bg2Bu+jxif56suJ9z4Z
	 zRwLQIivDfeZ290/ewoaHHjRSzasoCAToSfdhOFtJbQGtrltPWY5jd0HNkyQwh7aCU
	 5nV6+EThjpZjw==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Jiwoong Wi <dwdnlzj@gmail.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	bobtobabz@gmail.com
Subject: Re: [PATCH] SUNRPC: preserve the XDR encode limit after truncation
Date: Wed,  2 Dec 2026 11:41:05 -0500
Message-ID: <179622965743.229549.4930253067647346417.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202081044.97354-1-dwdnlzj@gmail.com>
References: <20261202081044.97354-1-dwdnlzj@gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Wed, 02 Dec 2026 17:10:44 +0900, Jiwoong Wi wrote:
> xdr_restrict_buflen() limits a session reply to its negotiated cached
> response size. When xdr_truncate_encode() moves the encoder back into
> the reply pages, it resets xdr->end to the end of the physical page.
> A following xdr_reserve_space() can then extend the reply beyond
> buf->buflen without taking the path that checks that limit.
> 
> An NFSv4.1 COMPOUND can leave READ data in the reply pages, truncate a
> partial READDIR entry, and then encode a LOCKT denial containing a large
> lock owner. The denied result does not pass the successful-result size
> check. nfsd4_store_cache_entry() consequently copies the overlong reply
> into a slot sized for the negotiated cache limit.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] SUNRPC: preserve the XDR encode limit after truncation
      commit: d959ea53b61708e58c2e19d6aaa00649b96780af

--
Chuck Lever

