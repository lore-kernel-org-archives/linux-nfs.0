Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050013;
	b=oOdUwYYELtUkqh3BVnjIs7mtPLdTBrzQGXMhl4D10FtslJudrH0XQ6RwogorPNsmR47s
	 I1Sdp6NC44eFg1sFlUY7TvUYl69MF7KgqJFNrwFTFHwGQZhUiVeDfczIiN4pJjPlTA9x5
	 3egZojxx2jwS+82nbeHGt2ZV5iUQ3F6pUORDHGUG14tWFY455f+qoIVx0Sqcfj6ZJDaQH
	 O2hlB0ThKrhoqKS3KbMRdIM2pOijA9CvWmWFCUe2zEbgU8haKooikc/lX4RaLajmpo8Bx
	 ZgDhf1V1bG9IGBtfATg1ewvoygRsDweh35vqPe6B+mQrPfpIqW2L4nRanl9ypb8W5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050013;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5za4R+t3t16e+8mlsAKSeTJ06HoPzpFXxpI6gHY26C0=;
	b=puh/ac8qSyer4NYmO9QfzP7jxNqjdfMnx4DtN8Be+9qsdjkPHXtIX3fHaff3bcIRBqZp
	 A/iRnmSS2lQOWVnwbGBCkhZfVDpMXPdyMU5yY/K0Zjzvi3OVr/UD1qZ8MvEpI5NDLW37d
	 W+jaWmtEwYbu5FOUVbskiW+V9eXGQUfQpm5jxBIXo789+YgfDL6lgPLebPLfoKp5QzctF
	 xTj+oPS6qgICDabpv4l3iLbdGuHVisdi18BWSdP7fU4jE9hNW5o8DWQGdQBcFSffOyta7
	 8FNEKT4SKfohe2iH5UqNbPEVUo2NIa538I6pkKRqJ+Jgjm9NdzeLZvmSFgIUMYYsGmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UyiB30/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FA4606A31C;
	Mon, 30 Nov 2026 14:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyiB30/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3240D1F000C1;
	Mon, 30 Nov 2026 14:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050012;
	bh=5za4R+t3t16e+8mlsAKSeTJ06HoPzpFXxpI6gHY26C0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=UyiB30/qaMO8LSHeJ4EQcrcXju9DzkGC2rwX7ak/8K8vNKMcThBgUxYol95qu6Zrf
	 S8qQoe2oiJzNdYXoIWZ9QJb/t80Jo+3pt5p5NBNpqyTzv3G7C3znk65Qy25SM9uz6m
	 SCWoXNCO02Itr7WtdyBxoEjXk02evqh+hCwdO/7/WUGzZS/8xXvLAGXPq4CXKVAI5+
	 6wf3EHafY8iP5Bm2AIwnngmDZSChOB3FCkpz8m5H7+7/rZ/Kc+H6LmsQr6NUz4T26c
	 /Ee/1Ssuc6yt5cFqbTtmnuar2NkVYgaMInVY+8tgNIteEyzP6cpZGu5I2ZSpGCuUq+
	 GYKZ1nXeIk+iQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 74AABF40066;
	Mon, 30 Nov 2026 09:46:51 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Mon, 30 Nov 2026 09:46:51 -0500
X-ME-Sender: <xms:W4wNa2roYOoEFfgjnQujz6SuBXquKtBhL2AOksq30ZSKlw1slgTnAQ>
    <xme:W4wNa_cEWeUGDM2tVLdS_nk31hnSC4C8YHsUL9qRLZpkTiJDyEIcTEPT1vTs2LPCY
    S6Pvf4ZZCMFGfAqPj8DM4dak9XlfolBTwdXV2-mzb_4OEeoBvgcdiw>
X-ME-Proxy-Cause: dmFkZTEixtSeC7kG0mBkiRBjx+JWHPpTPixO3P6rtdFHJhyPYGsUgxhvfAZD0LTAqsNmvg
    O8AGujcRvO4Ftd1UtDG6k8HODzBNJ4zf2QdDuNHSwOPK/8xwMI5+ovyE6HlVQWVtFIo0It
    SJ6/2BSu+7bIcWpb2qyRFMkqhtpaMp65uyt0IRlyiZQrTOk5sfH5lJYlGWn621A1kIKZ14
    yu/Kwyqrg0dZ5qCbiqsdgk6rtq1CxSBsr1uSgsbyOuxcm4nao0fSPQiJABhQx74ZVfA1T7
    vY3mpI6xkd0iY1BrGhz1OfTPeZ4TuOZSj2S7L+ZpIxVexS8k/RqCbfA93KTZd+MGV+FzAv
    5F8PFnJpgUoE1QgizGS71S2uvAzPd76ObwxQjCs750TUd5WmNZNNuuM0NFKWEBz9rZj7rB
    /6i3iNc9Sqq1jfdOu2+j1g4kGTqCZqi7WKh9eu2Q40ld8JmZrqRYOR2IuJSSPI6eoLheYX
    zD2ELArwTJsBMx3cIPBeb40r0zRLxTsNbuFTmOjPYwU30uAH5/WOgbzQNIgOTIGKmI/fgP
    4c0Vk1ORMyvB+vAlMiAIiqGFojlA5ReVyNMM5ZVVNUSBCwAQlmV9Qex4g9mp3SiyVdgOoO
    FM8c/Mmyf8F80h6bTcGutByNUp+YLW8D5jOOv8Qpa3PSrdJwsWGyVrPoYskQ
X-ME-Proxy: <xmx:W4wNa9NZ2_-hyH0o647lONaZ2q6Wq76cYoNQ8gO4YtaIQBWwTafU7A>
    <xmx:W4wNayPVasoofWYVmV6VPWxOjI0JTetQ-VPBH-ux7JUnzgVFvwWoBw>
    <xmx:W4wNa-gNguzMGl1ZPRnfR7zgP2NydcJIktnz-3eRi5wIVJp3ETDtQw>
    <xmx:W4wNa_vJbRzFDPBzysZ2a40_lsZqhJHUZeOZjCTVm95TAgpbWgOz1Q>
    <xmx:W4wNa0RWT-OiOpX-uax7h5QPuJfdhHwEscd-cOOPDpEOz4xaivQ5Ains>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 43807780070; Mon, 30 Nov 2026 09:46:51 -0500 (EST)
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
X-ThreadId: AeNcNqMWlwgg
Date: Mon, 30 Nov 2026 09:46:31 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>,
 "Jeff Layton" <jlayton@kernel.org>
Cc: "Amir Goldstein" <amir73il@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <f02d66aa-ed16-42e7-a462-aa3d048b28e3@app.fastmail.com>
In-Reply-To: <20261129014104.57284-1-ndokutovich@gmail.com>
References: <20261129014104.57284-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] exportfs: name open_by_handle_at(2) in the kernel-doc
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sat, Nov 28, 2026, at 8:41 PM, Nikolai Dokutovich wrote:
> The comment on struct export_operations mentions open_by_handle(2), but
> the system call is open_by_handle_at(2).  The same comment block already
> uses the right name for @permission and @open, and so does the commit
> that introduced this line (a39162f77f49).
>
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Reviewed-by: Chuck Lever <cel@kernel.org>


-- 
Chuck Lever
