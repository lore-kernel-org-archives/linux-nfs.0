Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641547;
	b=2/3ZzjeH3eKBpX+5uTqxeZRGAI5vLZkmqmyDA0fZhKnhFZkZiMCw/H3qzIH1lme8im2b
	 T4pG4nwcwaIYuChDtvWp+D93Mx78uq25mlxNfwHxA1D2V2Gq2mdAbsNVmSxE8yZbCAZpL
	 YuLBU0oyHdH9Ty8cLJz1eB3RlxbbxRd16BbPSGdmGA4hn3ZmV+mXVK5N4/K9EyI6xjGkX
	 PaNidPpr1RRet/Ho85Uivt6lYesqhSkarlwEE3ZnjnAD6uaGLgSyMb5DLTYM/WivzoCe3
	 wun5+AqG7/w9pYwaU38pYGP6lbfuC9ZJV/GML8U68nX5TAJUnG6tnwYBth6qFrfPzTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641547;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8kDRhrR586KlFEJGBi4OsfDlAIuQGQfNDF1sd2823dQ=;
	b=Wm/5fwVQD3t7xng0JwK/4f3uT0Av5Ks6A9BofA86HTFFbVr2MLo5DMRhrjB4AjAJ5Hvv
	 7Id+IOVztuFNws85boy6HIOIwqdWFEdWaIAsa4LGY9oROE+bGu4UdbBj2zqXuZj6/semm
	 Ftz4Vv1kMl7QGmPXQONXg70j2v85A6eLQPJnBl8rFbLUCpUFCjCgU6Z+luFgzi4WYRtYy
	 o45ff5NjVi2LkwojUWVPoNjjTxNgdCqTLFWJv8WYF7SwWzDD+XOmv17jfmdxhENllCbiP
	 DLuzbPxLRD/3VkPwT6BY3SgIFYnfnlPjF1Ufu+IK2j1KN7D4md8XczNWegCAEf7vb/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFdksKWT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B35606A32D;
	Sat, 19 Dec 2026 00:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFdksKWT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247681F000D9;
	Sat, 19 Dec 2026 00:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797641547;
	bh=8kDRhrR586KlFEJGBi4OsfDlAIuQGQfNDF1sd2823dQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YFdksKWT6OgD0rBddheYQa5UEUzQjRJpxsFHpBdzF9DQywq+DZ6Pp2ih8vZ1rbEId
	 N4+zniWgaWhRuc0IYaxawho+fmEc6gLY2KawdgrtfRp4kL5U97t8S/BjBXBe6tut1w
	 KtTZ8KVNcFY0Tq8xDqPNYV2rHme5F+sHCX5poE8Au5bcugDhz0c/kDKDIf1syNr/6C
	 KfFm3eZ4D9wBib2xG7MiNX5037uk5ln4ve2+1nZYfOTpNUgJNtzn4FC0fvHmCTBs0/
	 oWY6Embzm4KN2f7vTpbsE5aux3Ah4M13E3Dqs7IinY5poP2AXU/x6wYAETXUIBnSp/
	 RktH+H0UQJZ3g==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Andrew Stellman <bugs@stellman-greene.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] SUNRPC: Add a locked cache flush and purge helper
Date: Fri, 18 Dec 2026 19:52:23 -0500
Message-ID: <179764153580.634059.1899250571741794596.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182805.61393-1-bugs@stellman-greene.com>
References: <20261218182805.61393-1-bugs@stellman-greene.com>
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

On Fri, 18 Dec 2026 13:28:04 -0500, Andrew Stellman wrote:
> Add cache_flush_and_purge(), which advances flush_time under hash_lock
> and then purges the cache, for NFSD's netlink flush. Make write_flush()
> use the same locked update, because a netlink flush could otherwise
> update flush_time at the same time as a procfs flush.
> 
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/2] SUNRPC: Add a locked cache flush and purge helper
      commit: a7a8ff995f19dcea5bb1fb6756aca084633350b4
[2/2] NFSD: Advance flush_time and purge the file cache on netlink flush
      commit: f3346b0428fbafb9b633b3a4910efb1dcb0ef726

--
Chuck Lever <cel@kernel.org>
