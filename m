Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745813;
	b=VCraoSS53GoEJ28Ga3xSpFJyocHVn6GCWyc6e+zALT4xuyYqc4JHcLBrf6sKyy19f6dg
	 3m7AbD2Pn9EFSupE0e+gspofR+HSFcj2z3lgKk8aRHafFppAAGHX9kqOAACWzLjNpb17J
	 ODlnQlKm8Et9PacWRRJswCgttM5to6oDWD4fe8SR7RyktX5s1VlwSZIzMbmfvT1Kc+DTX
	 n5Ax+gnY5aqxq24MeyQBLJyXA2p0w6ho8ximhdBcB7KcGTGjg3ZK8cFs7zuhmG8+Ic8fp
	 gOFBgy6bKn4MgZhrJ6uAZ+rxdZSQhiV6maFC6lGaBap/W4xj7+txlqta096XcTWyyCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+q0jlq+LIL1ckszRBuZj5iHkInPRfW6no5zKH6PsWFo=;
	b=EBAsafKHv+AKx0dsEO1mnvnTc7nOQHRcmg9AA2Fos+BZe0cwvgwQfgiNA9Oli2siMCWX
	 Oeayk39Gmsl91263ee0c2G8IOrklL0196Un9xo2I8JQY4cq0GhyNC0KBWFq0z2wJgjwvB
	 7XRFglIDgKj21tBqj5SglwV6RPD0dJk853jm7Zyv6vxEWIrffjjBcZ1ULIjFRYSYqh8xS
	 1by/V2rnzoPsj+LKbTPLxyXYcz5tEFuhFVbN0GDP7eYFod5IFXrCv6X3eWWpaVNn5v38c
	 cEBrxvDM2TJ1xxefWGKdNMCJZXAkiXXjOAEsA7m5Of2yyulpP6kx6/QJ4TYlM+A6A1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB1aLawd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26ED4606A338
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 16:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB1aLawd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646331F00936;
	Tue,  8 Dec 2026 16:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745812;
	bh=+q0jlq+LIL1ckszRBuZj5iHkInPRfW6no5zKH6PsWFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BB1aLawdGkyGZfvU0A4uQqnTq589oGQjOVleF1947+Yd4IJ8LHN+jUY7qDeGzjhGS
	 cGHr7rrSm8XuzrkMkBWsQIZQXvUM4quiBGqAeAEthEhKNHEqcz4cmWHjH5K7J6NHEM
	 uAr+7IrvMSLwe1ibcv0dDpIry73QuHZwUOa5i9RpNz0gdp02/6dRtnqc6uKCz6PwC+
	 uPjzuek5qxEDcmxb+aFspnXnLD/iZs0H1lzCgLVbW4C+HF1yMVwiiRVK7rDAfLokKL
	 AIfBHxSnHy5QUv/BUZy3TOrXI+yP7PBb5xi5db2eVQ52h0DFjCAKkLBI2rPHpozzKj
	 gSUTIX8/emmQg==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Jiwoong Wi <dwdnlzj@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	bobtobabz@gmail.com
Subject: Re: [PATCH] nfsd: truncate partial GETDEVICEINFO replies on encoding errors
Date: Tue,  8 Dec 2026 11:03:28 -0500
Message-ID: <179674580201.357003.5917336630491223570.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208081715.61050-1-dwdnlzj@gmail.com>
References: <20261208081715.61050-1-dwdnlzj@gmail.com>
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

On Tue, 08 Dec 2026 17:17:15 +0900, Jiwoong Wi wrote:
> The block and SCSI GETDEVICEINFO encoder reserves eight bytes for the
> device address length and volume count, but fills them only after
> encoding the volumes. If the response buffer runs out during volume
> encoding, it returns NFS4ERR_TOOSMALL with those bytes unwritten.
> 
> nfsd4_encode_device_addr4() only rolls back a partial reply when it
> exceeds gd_maxcount. A client can negotiate a small session response
> buffer while supplying a larger gd_maxcount, causing the error reply to
> include the layout type and eight bytes of stale reply-page data.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] nfsd: truncate partial GETDEVICEINFO replies on encoding errors
      commit: bed1fe55298316db40f7c1fa94fd638a398427e7

--
Chuck Lever <cel@kernel.org>
