Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890616;
	b=bma8I2E/4/jJK1nLI4EoZCY4Vvf36bga6/4lx2eUB4IhCquzQ16I2FEIy+pngq+sZ1He
	 SPVJ9hKVcjhWFnlDSBFUxry5f2y5kmQeMZ2NEJqXehVmAZpLtk0ucfzDqMaV3TrfDuMZw
	 87Jzd6CmcAUsV3h9BJ58XcNIDo+Q4MIDWwAPKNaF4z2QATX5SMNBJI48ZOqDxaedZ5BMy
	 ybsV3gXnr9xYw7aqVJPS2zyVHKJ+623wIHR1MqjfS4b6k4LaVnWYqmscNvG5jVgRKJgIV
	 YBtIOhKcq5q4iXbSqnGbgNbZbr92Si2fxfp3En8GjMLPekCg6ICESxkmYxGnHqGyFLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=O/BWk2ZCmqCDha2UKn24EYBUewBe8vg1Nmklvli557w=;
	b=HHLhB/z8c2AX40IUDCqnEHByW5dnBIW9QTMO4BTx7XDBCp7kkPmZupHsJXGwqAoc9K4E
	 JLI87aiL9aWALNHi9sHe3s14hyttR/8+qkQwSI56BwWMnYp/o26EOAsZX6yvSJAaHeOej
	 k3IiUQDYIo7r/XaonynIZfIfUhBTHwEwmN3ZGLgA/s29rCduJTLzCtdfIPzfvnnoC7XCa
	 1sPKQCZfHPfyoQp7GkQ9Tie6lTZAoMcOJ0zbhqGGn/2kQc6vOXNIp0Rd0l6o29DmrSRa/
	 HNczK+z5Wid63T0hz5mYjPQ01jPLTV1/d5a8U+d5JEofPnQwh+8E98XZgzOC65GG9XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtwCUDdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27410606A31C
	for <linux-nfs@vger.kernel.org>; Sat, 28 Nov 2026 18:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtwCUDdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED6B1F000C1;
	Sat, 28 Nov 2026 18:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795890615;
	bh=O/BWk2ZCmqCDha2UKn24EYBUewBe8vg1Nmklvli557w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AtwCUDdWrfeZDjnkKeDlW2KvC8z2SkMF25MBdVORUz7Vu7OsfxZ4dCwM6AJWJ8kcq
	 0Qu9CD/cANuOVmliNjy8/1AVMMri7Ghvrlvdc5DikfYE/PyC0tD67pNjy0c+BZEaYr
	 M0eKdq7s1TzbTdaJAVGFTQFQpAhO5zwtY9MD777PBu/nE+NLNbgeJsz4OEOx4QKSsw
	 ifZhL80k12BGurK+tdwBRfXlHqFsZJ722/19L4vCt0bf1eUs9HksLfNRZ5E9iqbL3M
	 ISnbDxhu5WY2Gd2jdwYN47xlTZZZjNLazyZOK7YpHPN26kDgUMHLnSlJlMZ63vDQaN
	 2vT4u2yCKFnug==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Daejun Park <daejun7.park@samsung.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Christoph Hellwig <hch@lst.de>,
	Sergey Bashirov <sergeybashirov@gmail.com>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] nfsd: stop a block layout at the maximum file size
Date: Sat, 28 Nov 2026 13:30:11 -0500
Message-ID: <179589058140.2923532.6926131413210992512.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261126-nfsd-block-maxbytes-v1-1-1869942523f9@samsung.com>
References: <20261126-nfsd-block-maxbytes-v1-1-1869942523f9@samsung.com>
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

On Thu, 26 Nov 2026 10:45:24 +0900, Daejun Park wrote:
> nfsd4_block_proc_layoutget() calls ->map_blocks again for the rest of
> the range after each extent. If the range runs past the maximum file
> size, an extent from XFS reaches that size. The next call then asks
> for an offset at or past it. Since commit 29f3c1be4e55 ("xfs: clamp
> the pNFS layout range to the maximum file size"), xfs_fs_map_blocks()
> rejects such an offset with -EINVAL. The LAYOUTGET then fails with
> NFS4ERR_INVAL. pynfs GETLAYOUT1, a READ for NFS4_UINT64_MAX, fails
> this way.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] nfsd: stop a block layout at the maximum file size
      commit: 4f39cd2ac673848bd39cee50d7c5f75a1288a171

--
Chuck Lever

