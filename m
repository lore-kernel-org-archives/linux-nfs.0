Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324985;
	b=3kSVMiphZlq4652DNHpGzo3CYcWK7lIOI2PzDp6G6qnFQAnvigg9EUIHiKK1Pol4r7XE
	 ukBFoSGC3Rvf8e3pMUwWMgipBbVK2dcv5HNwrIddDZ+d+a82H4dhhtE39a3Yw7cAbpe12
	 kgULvxmZCvjoy8STaqoGyK5XKUfpYmbjSKWOlsCnHoxbVc8yL5qco3Ymo/nwJFS1nbS2o
	 BhfQxKFW99QkijahGri6z6hdgc7jhlyoA/bTQ3cZqiCEsne/obtuv19WD5oKIX7IkZi9w
	 TZSv0qtWikttjDBP8VGRVxWMY4Bs7hNdGpkmfpoeal/O0mtBAAjtTtK13yeuBhGLl5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324985;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4Tz/O7T+9v3/NH70nd7p5EpcdXx5U4zSXVdl2aisPQc=;
	b=x080GSEbTKWMsO94OrAYAV8gz8ajRs+T8gJlsJy7T7jlbjzaHCd9bbkBKV8t9TtFn0Iy
	 2ZtI2mLym62msJ0EHwrFkZc1ywPfCpNJ44YqfcTPwPnBUq4DospWWYnhDiHtbb4BA9LUt
	 PUXajFmN1cb9hlV7Hro/kLU8/Yef6GsBlCS9YYnkS0PPE4U6xnAA5y1GExRSE9Uccb/9b
	 LcF8OAeCm+ryFeFxlumEF6LhO9rGwIA5kP3xeCWKwz5QciHIZY4y2Lc7nZRgjr6Ry1/mN
	 Hd3E32hf69GP9Ijzc3tok0T0lbkawP8anZjlQ2bHYe1zHFQgk2IHJixttAIKm0m+h9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm6I6bvY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74601606A31D;
	Tue, 15 Dec 2026 08:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm6I6bvY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 823F01F01564;
	Tue, 15 Dec 2026 08:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324985;
	bh=4Tz/O7T+9v3/NH70nd7p5EpcdXx5U4zSXVdl2aisPQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hm6I6bvYkADLpMeLOjcO+yeRnEmyQB3ujYN3QT9Ot5/c6Otob3PWVWSI82xszAScX
	 /w6JEXuKJbqgwlFboL/wZ+vHuzk2hhJrqrmGfSXHlxVZs+r+6cPXORHtcPofCZxsnx
	 vFabn66x4seqAZ6J8yRKpc3Ey2iPIuE0+LrOVeLvxftMKTDP+QSVLG6Lw69SOduLfG
	 WbmKB8YVe43cvVpxJm9wQFLwt2aNKV86svbHrHopCt7JlIF4QzOUJsxvsR8CoSwfdb
	 cuh8jCIrlA4YA2KKL3W095tW4Y/+3UQh1gZhfqZeX578uXLgJq1ce+zPlIC6oAU7pM
	 mutzwhJCl95jA==
Date: Tue, 15 Dec 2026 09:56:19 +0100
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Amir Goldstein <amir73il@gmail.com>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 6/6] mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra
Message-ID: <20261215-gebunden-exzentrik-obskur-496445775544@brauner>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
 <20261215081102.GD27604@lst.de>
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
In-Reply-To: <20261215081102.GD27604@lst.de>

On Tue, Dec 15, 2026 at 09:11:02AM +0100, Christoph Hellwig wrote:
> On Mon, Dec 14, 2026 at 11:56:10PM +0100, Christian Brauner wrote:
> > FMODE_RANDOM and FMODE_NOREUSE are raised by fadvise(), f2fs and ksmbd
> > and only readahead, ceph and vma_has_recency() look at them.
> 
> I can't follow the sentence structure here.  Is the above just supposed
> to be a list with a few too many ands?  Or is there supposed to be some
> sub-grouping?

It's supposed to say that the two bits are only raised by fadvise() and
then a list of consumers. I'll rephrase that.
