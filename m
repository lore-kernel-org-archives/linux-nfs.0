Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124663;
	b=1xA9XICXeMwP+gbE1urf60i2PZ6xrC9i2tfCyzlYyEAW9Ye5ChFrMLD5X36TPAQ4fXhj
	 90jsdQ6dJ52OFi8QbA5KvqBLlNkuNudCiJyqqw3zGQs69Z5Ya7bsRm02VQbj4/DMog9ve
	 YIBnGTirpShWA2XXvTEQGlFB+dXv/XeEtLx1zLU202MI6a1TSOHfNl5RReTXVBfOBy66F
	 1OXXPfqqq2kVXTybqjebcOxJl4OpLsXcK+ouV7NDJ/7mNH8XYVs00HCkEgnNqzJyKPhnQ
	 knCvpuooNo6j94xOsBvEnVm60iATWTf3GojGJCicRc7iYjKm4Cu8SypZfDPrcwNazcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7+Lfu0nZMFpKjAwwq+VfgZMWob9v1ymm7EDNWZE2zy0=;
	b=1rxlxxO4SW6J35DBSZeU0LtbeBSn1+E42M45OhwgNw1un2NXUSctL0aPrGhYy73J9YyT
	 8NQW7+NQ02C58emLj+gxDAcyoGSavhg3ic9GZp44zpPeHBUZKlnpDal5hCW9M9vfcB+mv
	 8WOQn9Vgwac35d4TzQODVW5/EGv/0WvhMY/AYLZQKa99B9z3mVhGT5cvsbPEy6WO7j+ib
	 mjsIHgqjL2kSfGtkFJWxxVUHdA/2udiVBEbpyZbU6Fh/PX/VBgAv1QZN8NouVmT49kG8U
	 sWfWZx1L+7TJMDLeqJi6YAaeFYcw9+4wr+kbBSwFx+lRBKoinpZxwIVYadpNy4yRLDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5+i8eAi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DB8606A31F;
	Thu, 24 Dec 2026 15:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5+i8eAi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8321E1F000D9;
	Thu, 24 Dec 2026 15:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798124663;
	bh=7+Lfu0nZMFpKjAwwq+VfgZMWob9v1ymm7EDNWZE2zy0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i5+i8eAivBA/0Ug73CPZ+7pcsytt+66wog/lsh1RAZ42yYUcewOoQ9psWgLbyhHTm
	 QmMNt4j8uKVjBqivwPd1xIBOrOfboIzX6SiKJswUUyKjtQKudaDI+kgZm0Pn22XEzU
	 DBXrJw+3ANHBV871AAgtDsd7+y/xubJMpEmcwfYBJPwdIKMFitUzaa4nkwdAU0ExIu
	 azDjHL8kSBi0QWepCwMiGxCbDB6sqA8yCig4A0pOEerjfW4ihKbtcCVWC2IGplzoW+
	 Zs4NdRKmOMv3FSRY7xf2wt12sHQ+lqn167ZkvJalgQcOrF+76BB7XcvQG29S03bJB8
	 4YRQaeoD1TSPw==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Daejun Park <daejun7.park@samsung.com>
Cc: Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	pdaejun@gmail.com
Subject: Re: [PATCH 0/3] nfsd: two cases where a layout recall is given up too early
Date: Thu, 24 Dec 2026 10:04:19 -0500
Message-ID: <179812464404.1482525.17878053441848243445.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223-nfsd-layout-recall-lost-v1-0-8ba00d1a531e@samsung.com>
References: <20261223-nfsd-layout-recall-lost-v1-0-8ba00d1a531e@samsung.com>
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

On Wed, 23 Dec 2026 18:24:04 +0900, Daejun Park wrote:
> nfsd gives up a layout recall too early in two cases. Without a
> backchannel it drops the layout, and the operation that waits frees
> blocks the client still writes to (patch 2). After a lost reply it
> fences a client that is alive (patch 3, which needs patch 2).
> 
> Conflicting operations now wait for a layout holder that cannot be
> reached. In my tests a write took 103 seconds instead of 0.2 when the
> holder was dead, and a LAYOUTGET took 182 seconds instead of going
> through at once when it was alive without a backchannel.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/3] nfsd: split two helpers out of the layout recall code
      commit: 241a6fde23f163edb5917d86d668fa520a29c4b0
[2/3] nfsd: keep a layout whose recall has no backchannel to go out on
      commit: ce43bcc29905c8dc07c86c1b535d043d96bf4ee4
[3/3] nfsd: ask again when a layout recall gets NFS4ERR_RETRY_UNCACHED_REP
      commit: d39ea3e34f3512a39dd9222027224ed69c2508c0

--
Chuck Lever <cel@kernel.org>
