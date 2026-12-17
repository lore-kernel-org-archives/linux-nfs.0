Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539523;
	b=e5dXfyZREvKnGnDpwy+YUYI75G4zcHfSy79uieFv7fKrAAXaj4+OR5fildCFeTLhXxQQ
	 ZxL2qXf4HtxU0bwMkqd1dPPn7n5RdQYQJFlbm8kbYNFK8e+SX37qb6ylb94yihcpiQIua
	 tzeY3FheWp7DhUa0NFGGEZwH9Blen0rr9TDWximyUN7OJ1/Ajo//UmzuJZt4/thUiee+9
	 oWgpdu7MMyoIfnzDf4gZURE35G4CI+WKgR5XVoGpMAVYXODJOlatt0WsDa8yCbnpqGz9w
	 HvDq/XaPgkNfP3pC1WZHvy5pnBy/wMRHsBpZUWqVQOarQBLc4tC4p2J/4W+xpcM0hvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eX516iDdAiazajpA22zHUCe1lzfBd73XqbMPPe2vzNs=;
	b=xIDPUPy1hqiaWuyi0CEwZvGTHTulFwnGHXxmlS7NYlErzL6CKYff5z+O5QDO/tSterRQ
	 ZMy6rJ/YI+S8RM133aglxQfVSnOYrmM0KMRLF8wGINnfESI70UlCPIF6UGaZNP0EbgAMQ
	 baXQQaZ9hqzrFWwwVXbirg2g5DeQDiATknJoLJqjReGCoAC8tWr8kyJI9VxSFocYgJbo3
	 q7QMthE730Izl+JpNJMvyQTdfs5esYWR1k6I14CN+K1p9Uo5GmNvtvDltNYNqfM9T/XWU
	 PY+Gxskdt7pHWdtLcIhbjKECeuLs/XSCSWru/bPnZDoQctrqqmCc23sSA5qc/eCt1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmXvQgCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11978606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 20:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmXvQgCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB971F000D9;
	Thu, 17 Dec 2026 20:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539522;
	bh=eX516iDdAiazajpA22zHUCe1lzfBd73XqbMPPe2vzNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bmXvQgCN3knikArxcckvBUK7/Dzbb/KViMotsVMbQ2gZ4kBsfld5jOfOCCJghrSbt
	 OZn6lwhL9jCG6ory519Uppblrlye/Rlwggdc5W692kppZM+DB9w9nmlIIQBJJ1CrYK
	 XyEImntDs3py8o5NFnJJs0EetSxZLV+tK/74puhIu4uAmvG8VtH+Jv2hBWN28sIuQk
	 UbNUicoRyDW6Pd24zWYfbgARY9J9xL06G2x82aOp7YcZBNR1JuPEBI34VjhgzMY9Kr
	 xPgSUFdbsJWbGDVnivQnV9E4FF+T8dUKX+dtSjcxcEPONLd08F05A6hqmMFwvR46s+
	 ZXxNxR7KxYtjw==
From: Chuck Lever <cel@kernel.org>
To: linux-nfs@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Cc: jlayton@kernel.org,
	neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	brauner@kernel.org,
	agruenba@redhat.com,
	bfields@fieldses.org
Subject: Re: [PATCH 0/3] nfsd: umask fixes for NFSv4 creates and mode_umask
Date: Thu, 17 Dec 2026 15:31:59 -0500
Message-ID: <179753950916.391853.15434798499620147693.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217113517.24892-1-zakinko@snowrabbit.org>
References: <20261217113517.24892-1-zakinko@snowrabbit.org>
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

On Thu, 17 Dec 2026 20:35:14 +0900, Showta Ishizaki wrote:
> I ran into the first of these while testing ACLs over a re-exported
> NFSv4.2 mount: a default ACL on the directory underneath stopped overriding the
> umask, and files that should have been 0666 came out 0600. It goes
> back to 5aa8fd9cea2e, after which nfsd strips the umask itself on
> anything that is not IS_POSIXACL(). The VFS already strips it on the
> create paths nfsd uses, so patch 1 leaves it to the VFS, and patch 2
> drops the same check from NFSv3 CREATE, where the umask is always 0.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/3] nfsd: leave the umask to the VFS in NFSv4 creates
      commit: 99dcfe23d22aaa82795cf2b9c1c9fa678d48d14d
[2/3] nfsd: drop the umask check from NFSv3 CREATE
      commit: 108524f3e264180def65605e4aaf657fab999383
[3/3] nfsd: return NFS4ERR_INVAL for a bad mode_umask
      commit: c0d208377dfa1ac4710202dcbc8891f3ac49e305

--
Chuck Lever <cel@kernel.org>
