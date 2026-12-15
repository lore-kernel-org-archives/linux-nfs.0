Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325020;
	b=Vqq23feissGvK35/dQ29yjGQdyeomYQQLayFsaVIq1Ge/lMOXEifBrKvm/ocYEGX6/Iz
	 NlSzT1N+6Qs36WNJqF8bLiHrGK+/8f77UHBxl7ZWgrsL3CQrptsj9ASOMYHOCilqSJQY4
	 UMEJQ3lV77hXCVKNXylmDgGsgt1Juehy4nCrguDOTbjI4nkEF1UVXpwrI+xjAYZU4LQe/
	 KdiGOOI6Q1KIr8xC9NglC/nMLtarH1dqxu/twk8egEHDQ3+iJ6aamNzNCd6W7nTpdBDfR
	 PWAWe53o44+rBsKDOz1MsHVZkIf29vfZEThFw1s6WP/smJjIykygPlVOmg/pR1XFO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325020;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kgdKGAJFTKC5TwXdYORwhITR2zHQuxo/FdjON+6xYFI=;
	b=0BTpRympdnTRnQW1n6uJy2DimhqxqECmCn9rNZrbKbvs3GoAg7UF0hw5oBE7EfVwPH2T
	 QCpu36uW+wDAUHpPYxLlkBVekHhnDv7lzq5Hi/Gygyhk/G/bCG/Yif3xh1NSxFKQjs4yP
	 xof7cXgOkxBmoByaZrFQphcw8FVFJqFtoKOt1i+8rpvUT79+wNvQ3X6EnappaTpP4891P
	 +tAd/8Ihpv5M8kxlLdLYwWh/rbz1TGIPjq8zxjW9P/QHeSlJRFGvkYT1YHvPzwGcUe2WF
	 Rc3Nl5/Q9+0BqTNYTwNNM+u/D1TTpu16nmlBrtL76aOV1Q0Ox960j/CgW7hZxwQt3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZREFz0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24C4606A31D;
	Tue, 15 Dec 2026 08:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZREFz0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF751F00936;
	Tue, 15 Dec 2026 08:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325020;
	bh=kgdKGAJFTKC5TwXdYORwhITR2zHQuxo/FdjON+6xYFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EZREFz0e7yk8RmqHcwWG6vyflbhJzL+IfPN8xQwJfF97qXVe/WmSqwhiZ/WfOk10q
	 z40k0+1oyahBdD3Tu4V8CACrlQceLe8J70/Hr+mE52vQlwwYGB25vVu4U9R8qSr+/i
	 1dO5Vd1LCNiIvIZ5B5RRM8aWsosvZyZauJtoNqvVNIK9gnytrmORmpLJYlGI428yMc
	 vJBNBpS7h1BczrWl28XsYLVtXbZGnqJkttQWLb75ihwPH9wANzGiLVvxhAvpZI1wg5
	 nyCUriwEX3GidQLY/w8SX9NkVPQBkzf7asQdzIe5XxCF3kkm3872iRvp8qBpKBGKrQ
	 5rHgevJuzS7Bw==
Date: Tue, 15 Dec 2026 09:56:55 +0100
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Amir Goldstein <amir73il@gmail.com>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 1/6] fs: update outdated struct file comments
Message-ID: <20261215-holzplatten-garage-aufruf-c3e3ada95bfc@brauner>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-1-5ca8e0129dc6@kernel.org>
 <20261215080842.GB27604@lst.de>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215080842.GB27604@lst.de>

On Tue, Dec 15, 2026 at 09:08:42AM +0100, Christoph Hellwig wrote:
> On Mon, Dec 14, 2026 at 11:56:05PM +0100, Christian Brauner wrote:
> >  #ifdef CONFIG_SECURITY
> >  	void				*f_security;
> >  #endif
> > -	/* --- cacheline 2 boundary (128 bytes) --- */
> >  	errseq_t			f_wb_err;
> >  	errseq_t			f_sb_err;
> > +	/* --- cacheline 2 boundary (128 bytes) --- */
> >  #ifdef CONFIG_EPOLL
> >  	struct hlist_head		*f_ep;
> >  #endif
> > @@ -1296,7 +1298,7 @@ struct file {
> >  		freeptr_t		f_freeptr;
> >  	};
> >  	file_ref_t			f_ref;
> > -	/* --- cacheline 3 boundary (192 bytes) --- */
> > +	/* --- 176 bytes, 16 bytes left before cacheline 3 (192 bytes) --- */
> 
> I don't think these comments are useful at all.  The layout highly
> depends on the kernel config.

It is but it has served as a useful deterrent to willy-nilly shove
things into struct file by making it obvious the layout is very very
intentional.
