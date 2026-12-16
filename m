Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421014;
	b=B7O5X91EQAznB3iI4LakP3tEAveYGx4+n9JuR4tOyJgVIdfZZINHIdmHCqdMm1l7P7JC
	 SmIcWkBOTqy1fR+yMgloc+nGlGYgB6EOfrwpRpYhf1E3NbIodehUxqjSYw3o04zVUtDxa
	 pK1yHuRo6W6lrCMwze0dAnmT2Y4/hZeZcnLMpGF8f9+K98uNjkFVINFz7z4AvldLZC9OR
	 x0raRB+zepflfu3YIGXD8frotsk5sslWDk45MSM0JYf7tmDsuT3VzYKra49P3evqUnuwc
	 c2AD/JFQYXMHLgFNq7ojexp0oPyENYikmJ595VzKvxlj7Vd6sW0C+CuTn+kJrYhZc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421014;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=EarAWAraWXOOAAbw5vqSqEzg7cgS4NatGIQ3VrSHci0=;
	b=WhyUZ+Lh2Dl/3rMpUh//VKfAm6870LMlU//VymrkLjB4Z9VLOXxI/OiLQfmIOGLGZohB
	 ZIHNbEvzGuQVHAFdm+gHqiDiWHm2x2tsMfwz+z3S4UOLYehHgNZXagPcNBo156OYPOMTx
	 TpZipk50gHvYSyFGuEMfCG4rU1JFVUt32XC2fx3GVOmA1T514n928J80pldkXbntYll7K
	 O/l1oniWAe+LZrSmeSAodX8yhTv2VtyXW5PdODWcU/MhC9dLloVn3C7PsIJaDqdF9dSrp
	 vcbbs3lDf0OMKcZAIQNFMx+zDC3IyNxIReyIRxWnIzr4ezfImXc+E9i0KQ7tW51yeww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsYsTxp6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2AA606A31D;
	Wed, 16 Dec 2026 11:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsYsTxp6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 998A51F00936;
	Wed, 16 Dec 2026 11:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421014;
	bh=EarAWAraWXOOAAbw5vqSqEzg7cgS4NatGIQ3VrSHci0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DsYsTxp6mbpI7Rl3agz8NztL7kGJBVQJig/KgzA8OM0tmbXBU4tRKlkxpGUZH3/JH
	 PmaezbToEk7vZQAoUgyvpKYkwG/0YIrAeSSG0+NUIt7bPsTc1QFqYeH1YDzcweU5y+
	 FAunsnoitDFuHya6bERu5CRfxqM+w47CczpbxigADNX72tWV/tNhBXuo/Ydyba7v1c
	 bxMhD+Mci/9dI/cC5u2p7Sds5DyZvBu3N9HdEST57DJ0+hejXtQi+L17b6WgVjsM95
	 ouWjFlGMtnILiPOdEYX6o7Wd7Q4nTEQcF76swUV1gWwh1d4FsOWYlYXKUjxTqpzlKF
	 Pjo/oLk2+XIgA==
Date: Wed, 16 Dec 2026 12:36:48 +0100
From: Christian Brauner <brauner@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Amir Goldstein <amir73il@gmail.com>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 6/6] mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra
Message-ID: <20261216-schon-rangordnung-mitlaufen-10e3d11e62ae@brauner>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>

I performance tested this particular patch thoroughly and it regresses
things quite a bit:

│       row        │                    what runs                    │ f_ra (v1 6/6): faults / preads │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fx-8-8pread      │ 8 faulting + 8 pread threads, PROT_EXEC mapping │ −46% / −48%                    │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fr-8-8pread      │ same, PROT_READ mapping                         │ −44% / −46%                    │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fx-8-8pread-fa4k │ fault_around_bytes=4096                         │ −24% / −43%                    │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fr-8-8pread-fa4k │ same, PROT_READ                                 │ −24% / −50%                    │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fx-8-1pread      │ 8 faulting + 1 pread thread                     │ −10.5% / −25%                  │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fx-15-1pread     │ 15 faulting + 1 pread thread                    │ −11% (noise) / −23%            │

vma_has_recency() runs on every fault from lru_gen_enter_fault() and on
munmap/MADV_DONTNEED once per young folio. With the flag next to f_ref,
it reads the line that other threads write through f_ref and through
f_ra.prev_pos which every filemap_read() updates. Moving it around
doesn't really help either. So I think we should do what I had planned
for a while soon: add f_xmode into struct file that can be used for non
VFS FMODE_* flags for other _core_ consumers. I already had that work
for a while and performance wise it holds up.

So I'll drop 6/6.
