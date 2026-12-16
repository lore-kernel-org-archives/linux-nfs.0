Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446187;
	b=qPWMAklxZCSitAJPUVqvfclXacj5EEWZ+xnXVg+DyK40bhQDzEUnBpkH2FDRceEwfZ6E
	 O6NppVM3hNnVuVkyXs1zeHC7yba4BZfqt90Z3j/08VRJ/QCZ3DW7UtxwnybgbTUBbPanc
	 OtSlHjqqEEhinMLLtslIp63Nb2PxE7TuTTJ8vTT4e2+QRGwjcOJgqw9XOKqcGKcm73uPh
	 PpNJ8vKB1j5UqDF+Le4zxMHC2otVhqBqNAt2NP/YVGsVOvHrn/33JWVxd2UJeAPn43urP
	 y3VDJAWsuFml9frM+uhBixE+1FC3WNQ9loO7czBoYnVlPOfM3tvCN8no1M36KxCHBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hTYRhyLyqvY3m7dXEPfxIQpkgHH415OlrRQXXUKPd6Y=;
	b=o2U96qqIu/xPfCHF0uhwwpcjcSyUzLRw24ON0eA2YhE0q3BtDl5UuJ+xgxDY55FxrBxd
	 f19Ce0SB4x8KCexoJT/jlcWuOnnHSfwSu/TjMrAxSrxrvuDzCeEUtoo8WO+by8w0FQQ7p
	 nC17J4AR+SOEySJ5B2HAS8mFH2Gzc2V6igexOy2ch9SHLmBemOkQhb5x01GRf8RGn0oOO
	 xrabDd96AU50ACW64w7FoBO9TouzEJBdvxsFIu0nn5Phvy6zSk3QI3cFTrBCp1jqb8u7V
	 mVkzEEjQFljWqEijf60pZGDt/OUtNVQOG+VPDki4Dc93aHWl8BlMXUHS34wx72xvNKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCzH6Fwo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E596606A31D;
	Wed, 16 Dec 2026 18:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCzH6Fwo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196F81F01566;
	Wed, 16 Dec 2026 18:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446186;
	bh=hTYRhyLyqvY3m7dXEPfxIQpkgHH415OlrRQXXUKPd6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iCzH6Fwo+wleQUXXGwZICUtFYkhMtwj2R9xnmUylqKNZ/cYGyYL0BOmsYuTWpOrM2
	 3ppbEdQld8zzZlkuvjRHW85j0+JHPovWthXV3bICDyJV3sOQZaZSwrtbEqfTeMvvyT
	 UW7GUY/2NTl4v/AaxOVFQV9pOmYPTVRd4Q/WgruVAHmYC4s5LSIh4J8cRmZ4xeKkQp
	 8zuaPUY9ffQtbPHAld1earM6XFmFAj+utPYyOufZsbsVcEPkGXpdsKdbLZ4mALRb8J
	 V6Jf78bbhbhv1WSoO4QKp1VpqiZijRR8+g8mHSTgKd8GVhb7IMQU6ziWCo0xi51IFj
	 qdpGqsj8SH+KA==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Andrew Stellman <bugs@stellman-greene.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] NFSD: Reject netlink export replies without anonymous IDs
Date: Wed, 16 Dec 2026 13:36:23 -0500
Message-ID: <179744615481.29748.1331585257290981596.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216151903.84009-1-bugs@stellman-greene.com>
References: <20261216151903.84009-1-bugs@stellman-greene.com>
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

On Wed, 16 Dec 2026 10:19:03 -0500, Andrew Stellman wrote:
> nfsd_nl_parse_one_export() accepts a positive svc_export reply that has
> no ANON_UID or ANON_GID attribute and leaves both IDs at 0, so an
> all_squash export gets anonuid=0 and anongid=0. Return -EINVAL if either
> attribute is missing, as the procfs svc_export_parse() path already
> does.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Opus 5.5; I reviewed
> both of them.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: Reject netlink export replies without anonymous IDs
      commit: 70b4a5412c602c818fd56003d094a852d819a629

--
Chuck Lever <cel@kernel.org>
