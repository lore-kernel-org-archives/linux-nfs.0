Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990570;
	b=Iy0Qg4MkSnJ5daBrg4/Ugs1KNO0pTFiCGs8iEuI2K9049zQXOKObrc1JqssAaeFdLebJ
	 r+/qOYthDRjy6zdZqa1iW1qCAuy7j3+PGc38XhTorGHIWcTKeQ5sQEexZolnwyjja/LNy
	 tH4NvHkHKxh1LE4S+93JDQzXdG+xiLm4obzNKLyQauvM9dfRp7Jor3iI+aSJTu95N2kqz
	 1qDn06KLVf5WupY3qdy7PJDqzZXZhMm0zWDHrfpiZhRf1YBztX6esdr5b3Dw2ZI8giWbR
	 eCz1cTsVB7g2nyG7ZO5j3VmqCoHP9oYpMhoTEmidis8llaaYHqswPYf5eyzJH6qfYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990570;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CnDD8iCUrBqyUA3AQrnSrGKCT6rPmVc/WyAWyGXKRM0=;
	b=n60D6snIw/DZp5on/97MzK0tl/xnklBGntuIHFQpV+YIWwLXR0Lnv1aDmRp4Qu/Gd1qW
	 SjCx+/EH0/eW912aH1aK0g3R/NcBNKtRfG31zPHDCox+VHhdfewpQ8R5pLT1THjmUZZRY
	 1tPRN3FlMKnYfsO01jIYWbDgG8E4y8kSdz2WFpb60E1Vu+oZ1mj/h11XMdbNA+/bF2v5D
	 NYDHyRIVgef4di1L53+Xx1jSvNHO7o2WefE7oIEvk2GjO60WLG7cUAESRakt+uS07DrQu
	 vHoK36jIFW/8mqO0h+N70mPP4LmP1ZsjlHokJDQEYI9DYO6YTiKcVcrwRQPyNn1U3Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOb15r4B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CCE606A31A;
	Wed, 23 Dec 2026 01:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOb15r4B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06F51F000D9;
	Wed, 23 Dec 2026 01:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990570;
	bh=CnDD8iCUrBqyUA3AQrnSrGKCT6rPmVc/WyAWyGXKRM0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fOb15r4Br3fSVJD1kQyBv8GLc0uOAWNAIXxMtM9GuSeIKoKfKuOnfPt1RV3Bg6Rf6
	 vu/5CN9vqkGS5ItmPJH795tIa2dOVZqcrY1PNsEW4eRtE1N6gvVBBoPJ3fcFai17Bp
	 JXHkTSX8fpLbdzYuJYLmSiMIT7mL7Bc1yKoiPTwh03NOpo3rgyO5MTTZ/u8nDEcgY2
	 juHoswJ95idZZBxLS6CWslDmd+A3Pp7rMGw6qQRtYgSWRsVtRjIpctm6tn9ykPy4a/
	 Wbq4M+C/PEas4Nc3JMYIUAu3YetqhnB9p3fh8i9AlgYBMFcLVxcMBSYw+JPo79Ds6t
	 cTdz/1NohhOaw==
Date: Tue, 22 Dec 2026 20:49:28 -0500
From: Mike Snitzer <snitzer@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org, Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Message-ID: <aysoqBx4PhOMeHXx@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <aybV-VcjXdxKfNNf@kernel.org>
 <20261222070233.GA7845@lst.de>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222070233.GA7845@lst.de>

On Tue, Dec 22, 2026 at 08:02:33AM +0100, Christoph Hellwig wrote:
> On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
> > Can a maintainer please pick these fixes up for the 7.5 merge?
> 
> Only 1 and 2 qualify as fixes, the rest is still as controversial
> as ever.

Christoph,

Sorry, what?  You don't get to cheaply assert that without backing it up
with _any_ substance.  WTF is controversial about patch 3 or 4+5?
Explain yourself.  Drive-by tainting of my or others' work isn't OK.
You being this overtly petty _and_ wrong is unacceptable.

I dropped the commits you campaigned to taint as "controversial". (every
change you cannot be bothered to properly review isn't "controversial")

Others,

From the cover letter [0]:

"These five patches are the fixes from the DONTCACHE series: v13 1/7,
2/7, 3/7, 6/7 and 7/7.  They stand alone.  The rest of the series, which
keeps partially written folios for subsequent writes, is held back for
more work."

FACT: _all 5 patches in this series fix DONTCACHE_, all with Reviewed-by
from people who kindly cared to look properly.

Christian and/or Matthew, please pick these _FIXES_ up.  I would
appreciate anyone backing me up that this series isn't controversial.
(That I even need to ask for that is sad in and of itself).

Mike

[0]: https://lore.kernel.org/linux-nfs/20261208040551.94273-1-snitzer@kernel.org/
