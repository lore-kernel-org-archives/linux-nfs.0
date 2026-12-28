Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471242;
	b=cRr9Ap4+OX3x9EYUQvKPAD0nhaK1jO6xXg0pgt+CXqm9VokVKLfLXo5vMzHdnB7jEt5S
	 4UprU4Z0jQMiIBYJZqmucUjMbcZcFbrdtUZBY2XtPQPp8Fm0w0r/aPRIfbtBtI3MnvfJa
	 wuYtXTqRrkU4N55xwf+pKjYnhJVbAXWR1SkIbMmIDfcFySdkZag9bNBSOUW1P8nCa7y5P
	 H/nf6+giOPPSaH99Tk8VYY2s4GmrUZMNd3QpL+Ddus+VEPQKWSJu0eTQmLHSJq2yNCbfI
	 kNqBxNkQN1O+wvs95Bs+oEL2vrN0UlnO8IlDiK2q7cEN5qHamb2uEkJcNs0d7dRm+Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cAOU7HUkGuHMAgSTdDm8CVTdS/eEAIBv2MA0mXK247U=;
	b=i3S0YvlSjaT1JlcbKafh6+LdsS6k3ixVpe1xPk6IkWJR+IIRqLj4g7hk8DKp7jHAb4pz
	 L+pDcBYoz3Ctn32D7GSKeZoURzdPTF4epjij1tZIO4k/AOMWnuF8eZwgHtQPG6G49kFoR
	 0v9GjIbC28rq46eSk6r6cvp0T3G4mcfnMU1VbpZwnkblYLlVUUN+911HNkJWOhgxBDghO
	 L+2Z2+kEfRIWThlOk0ETfooIWLO8Xvm6w5axuERkqOFKWaXJYLQPq4oDIDYdReRATeVDT
	 5dtlsaXJyfzq3HEzDmxgdJLuQWlcf6JT8r3ztXjNePyG8jg3cBs3UVrB4cv0DHLHQcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2vu+eXt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF61606A682
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 15:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2vu+eXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21CE51F000DB;
	Mon, 28 Dec 2026 15:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798471242;
	bh=cAOU7HUkGuHMAgSTdDm8CVTdS/eEAIBv2MA0mXK247U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K2vu+eXtdYipNy62vUQDqsIeuuYlGtNe9P93PSu5/uGaQhz8bnbiSmuQqG1NkxTZV
	 cRLNF0Y/bh3O5ga4BLpLq9IdhY/0pXof3eNP1cL8OOk2Rt69EEVQqzqW6QAleNjhMN
	 5NS6m+l9zzGcC50aCGeaJn2TzycXjW2WRU4+2InLOyUY+DkZrBtL8/TqtjQaV8SsOY
	 pdeqLh0fnpnMs+h5HfcAMxDFEAKI5fS0FK+ddZGP4p40ILFpN/RR6P1OvR+bd5R/yE
	 Di3Ox/JQC11bWERHbkxLETpo/DpGH2bIsuIgDfcEpkp3l1WErTEYrytbo4gFuofi+t
	 Zsk36OuRQuNgg==
From: Chuck Lever <cel@kernel.org>
To: linux-nfs@vger.kernel.org,
	Zorro Lang <zlang@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>
Subject: Re: [PATCH v2] NFSD: Require at least two slots for new NFSv4.1+ sessions
Date: Mon, 28 Dec 2026 10:20:38 -0500
Message-ID: <179847122082.2467742.3724386224647109370.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135211.2799814-1-zlang@kernel.org>
References: <20261228135211.2799814-1-zlang@kernel.org>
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

On Mon, 28 Dec 2026 21:52:11 +0800, Zorro Lang wrote:
> A single-slot forechannel session leaves no room for concurrent
> state recovery: a single OPEN blocked in __wait_on_freeing_inode()
> while holding the only slot can deadlock an eviction-time DELEGRETURN
> trying to free that same inode.
> 
> Even with the session slot shrinker removed, a new forechannel
> session can still end up with a single slot when nfsd runs with one
> thread, when a client requests ca_maxrequests == 1, or when memory
> pressure in alloc_session() trims a new session down to one slot.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] NFSD: Require at least two slots for new NFSv4.1+ sessions
      commit: 3680e91eef4d9990df3fa4c8eb2da1f8d0f16a9a

--
Chuck Lever <cel@kernel.org>
