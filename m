Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124671;
	b=TApl42xPCenHUy5Dj4ity8g89H/yD73XJvqIAvKXaLnx7B7zzYNUxXHDHaVjuYNNDkCY
	 zw1VRZHRvpe+Kkix4s6IULxUVtKCFnxe7anydRZuKG6dfPly6/h3t03ThzyHiI9Znzxig
	 823siMGks6t1tk5RLMW8+AdDM947z49vnCKUkYOqF4+XQDauTsPM7ZCSpt0FzL+5YcNnt
	 EW9P018AsBS6pkXl+O6dbc4bRbZU7fYcanXyTVFS2ARveGMBGDXDFuVP2wjb2QX8+35oP
	 xWXSRh/WxaVnDMwnTH+S+cUIxNZGgSTrQ6V5wHF3dGQvFgJMCq1hIJ+L4S+HInuYw2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LF0p76Ucp/j4EnxQ9rV9MQFamj/cDi4r9jdlOziT3ME=;
	b=OX/hKq6Wf8ytY+7LcFtyjH6n+S9uOe7h8ICDbbmFO+qzQ1ejh+AQXPlIxTAC0YO7ToK+
	 I499HYSIYGlL6e+FJTvL3T6EMM0xGmZYcPOq43bjs8Bgvz+fhP4Mz/DFJnz6FZLkqDYma
	 jQixGL4VDy+gqDHMaTCa8d3XDdPQuk2aLF3ZK4eShV6bq73KSS+d6pK7Pt/V54oKvbaUt
	 yyxwOKN6F1c+vtAWVAReQc3SsEt+Yid/KwKSsdB5+Udnu6h9+0FaBMjbhGP9/84p7xfnS
	 IY2bDl8Ye3xLiRvdKimfsAtliZt7+3YyzEUhmBezBBZK3hRc4L9I4EomXjqS+9ydCAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpbKOpb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2FA606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 15:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpbKOpb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D9E31F000D9;
	Thu, 24 Dec 2026 15:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798124670;
	bh=LF0p76Ucp/j4EnxQ9rV9MQFamj/cDi4r9jdlOziT3ME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SpbKOpb1/boj4c4D+m9SW8q4MSgrudGgzX7emDbQkUxGADy7P5N6cmDUAOEIW5lYT
	 9svm+ECSSj7h8pzkltQgzM23uwsVEMqSJ+gAiZFRQiUKSOUT9Vj6aRO7flp7Mg9oht
	 DUQkHJJXmdoUIZ8dKw+x8afnfJVaHYuD84qIY7vgswQKk6b4Gvrx50cbE4vVik1tju
	 NaT1lxF6dXMqUe2mR03F/d7uHAdJQMYyhoIgHiw4jAQc7HFW80Nh765OVF2lBemEXG
	 wJeSyKLn4jFUwkWTkDWF3Cvfl0kNO4gKg3XaPuklGjoms/uuxFBkIYi9k46ioCbsE3
	 dbNdUMMakQn8A==
From: Chuck Lever <cel@kernel.org>
To: linux-nfs@vger.kernel.org,
	Jeff Layton <jlayton@kernel.org>,
	Zhenwen Liang <zhenwenliang@google.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Subject: Re: [PATCH] NFSD: Don't expire a client twice when the laundromat is reaping it
Date: Thu, 24 Dec 2026 10:04:27 -0500
Message-ID: <179812464404.1482525.16908878369579721137.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223001559.3711242-1-zhenwenliang@google.com>
References: <20261223001559.3711242-1-zhenwenliang@google.com>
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

On Wed, 23 Dec 2026 00:15:59 +0000, Zhenwen Liang wrote:
> Writing "expire" to /proc/fs/nfsd/clients/N/ctl (root only) can race
> with the laundromat or courtesy_client_reaper(), which unhash a client
> under client_lock and park it on a private reaplist through cl_lru.
> force_expire_client() takes a non-empty cl_lru as "still hashed", so it
> unhashes and expires the client again: __destroy_client() runs twice
> (refcount underflow, use-after-free) and the reaplist, walked without
> client_lock, can be corrupted.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: Don't expire a client twice when the laundromat is reaping it
      commit: 2da0b82de56695ee606eef0c7a1c6747496277fe

--
Chuck Lever <cel@kernel.org>
